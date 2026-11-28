# mac-keys — build the Debian package
#   make            build dist/mac-keys_<version>_all.deb
#   make install    build, then install it with apt (asks for sudo)
#   make check      sanity checks (shell syntax, python, templates)
#   make clean

VERSION := $(shell dpkg-parsechangelog -S Version 2>/dev/null || sed -n '1s/.*(\(.*\)).*/\1/p' debian/changelog)
PKG     := mac-keys_$(VERSION)_all.deb
BUILD   := build/pkg
SOURCES := $(shell find src debian tools -type f) README.md Makefile

.PHONY: all deb install check clean

all: deb

deb: dist/$(PKG)

dist/$(PKG): $(SOURCES)
	rm -rf build/pkg
	install -d -m 755 $(BUILD)/DEBIAN
	install -D -m 755 src/bin/mac-keys            $(BUILD)/usr/bin/mac-keys
	sed -i 's/@VERSION@/$(VERSION)/' $(BUILD)/usr/bin/mac-keys
	install -D -m 644 src/keyd/mac-keys.conf      $(BUILD)/etc/mac-keys/keyd.conf
	install -d -m 755 $(BUILD)/etc/keyd
	ln -s ../mac-keys/keyd.conf $(BUILD)/etc/keyd/mac-keys.conf
	install -D -m 644 src/share/layouts.tsv       $(BUILD)/usr/share/mac-keys/layouts.tsv
	install -D -m 644 src/autostart/mac-keys-user.desktop \
	                  $(BUILD)/etc/xdg/autostart/mac-keys-user.desktop
	install -D -m 644 debian/copyright            $(BUILD)/usr/share/doc/mac-keys/copyright
	install -D -m 644 README.md                   $(BUILD)/usr/share/doc/mac-keys/README.md
	gzip -9n -c debian/changelog > $(BUILD)/usr/share/doc/mac-keys/changelog.gz
	chmod 644 $(BUILD)/usr/share/doc/mac-keys/changelog.gz
	python3 tools/gen-templates.py src/share/layouts.tsv > $(BUILD)/DEBIAN/templates
	install -m 755 debian/config debian/preinst debian/postinst debian/postrm $(BUILD)/DEBIAN/
	install -m 644 debian/conffiles $(BUILD)/DEBIAN/
	sed -e 's/@VERSION@/$(VERSION)/' \
	    -e "s/@SIZE@/$$(du -sk --exclude=DEBIAN $(BUILD) | cut -f1)/" \
	    debian/control > $(BUILD)/DEBIAN/control
	find $(BUILD) -type d -exec chmod 755 {} +
	mkdir -p dist
	dpkg-deb --root-owner-group -Zxz --build $(BUILD) $@
	@echo "→ $@"

install: deb
	sudo apt install "$(CURDIR)/dist/$(PKG)"

check:
	sh -n debian/config
	sh -n debian/preinst
	sh -n debian/postinst
	sh -n debian/postrm
	sh -n install.sh
	python3 -c "import ast,sys; ast.parse(open('src/bin/mac-keys').read())"
	python3 tools/gen-templates.py src/share/layouts.tsv > /dev/null
	@echo "OK"

clean:
	rm -rf build dist
