# mac-keys

**Ton clavier Mac sous Linux, comme sur macOS.** ⌘C / ⌘V pour copier-coller (même dans le terminal), ⌘Tab pour changer d'appli, ⌥ pour les caractères spéciaux, et la bonne disposition Mac pour ta langue, réglée pour toi à l'installation.

Fait pour Ubuntu dans une machine virtuelle sur Mac (UTM, Parallels, VMware Fusion). Ça marche aussi pour Linux installé directement sur un Mac, et sur toute distribution basée sur Debian.

[English version](README.md)

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/SebastienRiv/mac-keys/main/install.sh | sh
```

Ou télécharge `mac-keys_all.deb` sur la page [Releases](https://github.com/SebastienRiv/mac-keys/releases), puis lance :

```bash
sudo apt install ./mac-keys_all.deb
```

Pendant l'installation, on te demande **la langue de ton clavier Mac**. mac-keys présélectionne ta langue actuelle. Une fois l'installation terminée, ferme ta session et rouvre-la.

## Ce que ça fait

| Sur ton clavier Mac | Sous Linux |
|---|---|
| ⌘C ⌘V ⌘X | copier, coller, couper, **y compris dans le terminal** |
| ⌘Z ⌘⇧Z ⌘A ⌘S ⌘F ⌘T ⌘W ⌘Q ⌘N ⌘P… | comme sur macOS |
| ⌘Tab / ⌘⇧Tab | changer d'application |
| ⌘Espace | recherche (vue d'ensemble GNOME) |
| ⌘H | masquer la fenêtre |
| ⌘← ⌘→ / ⌘↑ ⌘↓ | début/fin de ligne, début/fin du texte |
| ⌘⌫ | effacer jusqu'au début de la ligne |
| ⌥ + touche | caractères spéciaux gravés sur ton clavier (⌥N = ~, ⌥( = {…) |
| ⌥← ⌥→ / ⌥⌫ | se déplacer ou effacer mot par mot |
| ⌃ Control | reste Control : ⌃C arrête toujours une commande dans le terminal, comme sur macOS |

Dispositions proposées : français (France, Belgique, Suisse), allemand (Allemagne, Autriche, Suisse), anglais (US, UK), espagnol, italien, portugais, néerlandais, suédois, norvégien, danois et finnois. Tu peux aussi choisir « garder ma disposition actuelle » pour n'avoir que les raccourcis.

## Commandes

```bash
mac-keys status                  # disposition actuelle, état du service
mac-keys list                    # dispositions disponibles
sudo mac-keys set-layout fr      # changer de disposition (ou : sudo dpkg-reconfigure mac-keys)
```

## Comment ça marche

- **[keyd](https://github.com/rvaiya/keyd)**, un petit service de remappage de touches des dépôts officiels Ubuntu/Debian, fait agir ⌘ comme Ctrl et ⌥ comme AltGr. keyd travaille au niveau du noyau, donc ça marche pareil sous Wayland, sous X11 et en console. Les règles sont dans `/etc/mac-keys/keyd.conf` et tu peux les modifier (puis lancer `sudo keyd reload`).
- ⌘C / ⌘V / ⌘X sont envoyés en **Ctrl+Inser / Maj+Inser / Maj+Suppr**. Toutes les applis Linux comprennent ces raccourcis, les terminaux aussi, et dans un terminal Ctrl+C doit rester « interrompre ». mac-keys règle le côté terminal pour Ptyxis et GNOME Terminal.
- La **version Macintosh de ta disposition** est réglée pour tout le système (`localectl`) et pour chaque utilisateur GNOME à sa connexion, pour que chaque touche donne ce qui est gravé dessus.

## Bon à savoir

- **UTM / Parallels** : si macOS intercepte ⌘Tab ou ⌘Espace avant la VM, active la capture du clavier dans les réglages de la VM.
- Dans le terminal, ⌘T / ⌘W n'ouvrent pas et ne ferment pas d'onglet. Utilise ⌃⇧T / ⌃⇧W.
- Les raccourcis GNOME qui utilisent la touche Super ne sont plus accessibles avec ⌘, sauf ⌘Espace.
- **Arrêt d'urgence** : si le clavier fait n'importe quoi, appuie sur **Retour arrière + Échap + Entrée** en même temps. Ça coupe keyd.
- Sur un autre bureau que GNOME (KDE, XFCE…), tu as les raccourcis et la disposition du système, mais la disposition de chaque utilisateur n'est pas réglée automatiquement.

## Désinstaller

```bash
sudo apt remove mac-keys          # raccourcis désactivés tout de suite
sudo apt purge mac-keys keyd      # oublie aussi les réglages et retire keyd
```

Ta disposition de clavier reste telle quelle. Change-la dans *Paramètres → Clavier* si tu veux.

## Pourquoi pas Toshy ou Kinto ?

[Kinto.sh](https://github.com/rbreaves/kinto) et [Toshy](https://github.com/RedBearAK/toshy) sont d'excellents projets qui ont le même but. Kinto n'est plus maintenu et a été conçu pour X11. Toshy est très complet : il change les raccourcis selon l'application. En échange, il demande un environnement Python, des paquets téléchargés depuis PyPI, une extension GNOME Shell sous Wayland et plusieurs services en arrière-plan.

mac-keys prend un chemin plus léger. C'est un seul service des dépôts de la distribution (keyd) et un court fichier de configuration, sans rien télécharger pendant l'installation et sans extension qui peut casser quand GNOME est mis à jour. Il règle aussi la disposition du clavier, ce qu'aucun des deux autres ne fait. Si tu as besoin de raccourcis différents dans chaque application, Toshy est le meilleur choix.

## Compiler soi-même

```bash
make          # → dist/mac-keys_<version>_all.deb
make install
```

Pousser un tag `v*` construit le paquet sur GitHub Actions et publie une release.

## Licence

MIT
