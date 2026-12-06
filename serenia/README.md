# SERENIA Assistance

Client de prise en main à distance de SERENIA SASU, basé sur [RustDesk](https://github.com/rustdesk/rustdesk)
(licence AGPL-3.0). Ce dépôt est un fork public de RustDesk : le code modifié est disponible ici,
conformément à la licence.

## Ce qui change par rapport à RustDesk

| Élément | Où |
|---|---|
| Nom de l'application (`SERENIA`), serveur `remote.serenia.art` et clé publique intégrés | `serenia/apply-branding.sh`, appliqué à `libs/hbb_common` pendant la compilation |
| Icônes (application, barre des tâches, zone de notification) | `res/icon.ico`, `res/tray-icon.ico`, `flutter/windows/runner/resources/app_icon.ico`, `res/*.png` |
| Logo de l'écran d'accueil | `flutter/assets/logo.png`, `logo_light.png`, `logo_dark.png`, `icon.png` |
| Couleurs (or SERENIA) | `MyTheme` dans `flutter/lib/common.dart` |
| Informations du fichier .exe (éditeur, description) | `flutter/windows/runner/Runner.rc` |
| Compilation Windows | `.github/workflows/serenia-windows.yml` |

Les autres workflows de RustDesk ont été retirés : seuls ceux nécessaires à la compilation Windows sont gardés.

## Compiler

GitHub → onglet **Actions** → **SERENIA Assistance (Windows)** → **Run workflow**.
Compter environ 40 à 60 minutes. Le fichier `SERENIA-Assistance.exe` est ensuite à télécharger
dans la section **Artifacts** en bas de la page du run.

## Changer le serveur ou la clé

Modifier les valeurs par défaut en haut de `serenia/apply-branding.sh`, puis relancer le workflow.

## Mettre à jour depuis RustDesk

Sur la page du dépôt GitHub : **Sync fork**. En cas de conflit, garder les versions SERENIA des fichiers
listés plus haut, et vérifier que `serenia/apply-branding.sh` trouve toujours ses motifs
(le workflow s'arrête avec une erreur explicite sinon).
