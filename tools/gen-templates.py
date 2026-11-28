#!/usr/bin/env python3
"""Build debian/templates from src/share/layouts.tsv (single source of truth)."""
import sys

rows = []
with open(sys.argv[1], encoding="utf-8") as f:
    for line in f:
        if line.strip() and not line.startswith("#"):
            rows.append(line.rstrip("\n").split("\t"))

for r in rows:
    if len(r) != 5:
        sys.exit("layouts.tsv: expected 5 tab-separated columns: %r" % r)
    if "," in r[3] or "," in r[4]:
        sys.exit("layouts.tsv: labels must not contain commas: %r" % r)

ids = ", ".join(r[0] for r in rows)
en = ", ".join(r[3] for r in rows)
fr = ", ".join(r[4] for r in rows)

sys.stdout.write("""Template: mac-keys/layout
Type: select
Choices-C: %s
Choices: %s
Choices-fr.UTF-8: %s
Default: keep
Description: Language of your Mac keyboard:
 mac-keys will set the Macintosh version of this layout, so that every key
 types what is printed on your Mac keyboard (Option+N for ~, and so on).
 .
 The macOS shortcuts (Cmd+C, Cmd+V, Cmd+Tab...) are enabled whatever you
 choose. You can change this later with: sudo dpkg-reconfigure mac-keys
Description-fr.UTF-8: Langue de ton clavier Mac :
 mac-keys va régler la version Macintosh de cette disposition, pour que
 chaque touche donne ce qui est imprimé sur ton clavier Mac (Option+N pour
 ~, etc.).
 .
 Les raccourcis macOS (Cmd+C, Cmd+V, Cmd+Tab...) sont activés quel que soit
 ton choix. Tu pourras changer plus tard avec : sudo dpkg-reconfigure mac-keys
""" % (ids, en, fr))
