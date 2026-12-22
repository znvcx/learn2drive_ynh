# Learn2Drive pour YunoHost

[Learn2Drive](https://github.com/znvcx/learn2drive) aide un parent à apprendre la conduite pratique à ses enfants, étape par étape. Ce dépôt contient son paquet YunoHost. Il n'est pas dans le catalogue officiel : on l'installe par son adresse.

## Avant de commencer

- YunoHost 12.1.17 ou plus récent.
- Un domaine avec un certificat HTTPS (**Domaines**, puis **Certificat**). Sans lui, l'application ne s'installe pas sur l'écran d'accueil et ne s'ouvre pas sans réseau.

## Installer

Depuis l'administration web :

1. Ouvre **Applications**, puis **Installer**.
2. Tout en bas, choisis « Installer une application personnalisée » et colle `https://github.com/znvcx/learn2drive_ynh`.
3. Choisis le domaine, le chemin (`/learn2drive` par défaut) et le compte administrateur.
4. Laisse l'accès aux **visiteurs** : l'application a ses propres comptes, et les liens d'invitation en ont besoin.
5. Laisse les inscriptions fermées si l'application est pour ta famille. Tes proches entrent par invitation.

Ou en ligne de commande :

```bash
sudo yunohost app install https://github.com/znvcx/learn2drive_ynh
```

## Première connexion

1. Connecte-toi au portail YunoHost avec le compte administrateur choisi, ouvre Learn2Drive, puis crée ta famille. Sans le portail, crée un compte avec le **code d'installation** affiché à la fin.
2. Ajoute un enfant, avec son pays et sa boîte de vitesses.
3. Dans **Famille et accès**, crée un lien pour l'enfant et un autre pour le second parent. Chaque lien sert une fois et dure sept jours. Un compte YunoHost n'est pas nécessaire.
4. Pour l'IA, colle ta clé dans **Réglages**. C'est facultatif.
5. Sur le téléphone, ouvre le menu, puis **Installer l'application**.

## Mettre à jour

```bash
sudo yunohost app upgrade learn2drive -u https://github.com/znvcx/learn2drive_ynh
```

## Sauvegarder et restaurer

```bash
sudo yunohost backup create --apps learn2drive
sudo yunohost backup restore NOM_DE_L_ARCHIVE --apps learn2drive
```

La base et le secret qui chiffre les clés d'IA font partie de l'archive.

## En cas de problème

```bash
sudo yunohost service log learn2drive
sudo yunohost service restart learn2drive
```

Accès administrateur ou mot de passe perdu : la marche à suivre est dans la page de l'application, dans l'administration YunoHost ([doc/ADMIN_fr.md](doc/ADMIN_fr.md)).

## Fonctionnement du paquet

- Node.js 22 est installé à part, sans toucher à celui du système.
- L'application écoute seulement en local ; nginx la relaie.
- La base SQLite est dans `/home/yunohost.app/learn2drive`.
- Le changement de domaine ou de chemin est pris en charge.

## Licence

MIT, comme Learn2Drive.
