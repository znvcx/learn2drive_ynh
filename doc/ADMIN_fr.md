### Réglages

Tout ce qui est propre à Learn2Drive (clé d'IA partagée, inscriptions, quota quotidien, budget mensuel, comptes) se règle dans l'application elle-même, page **Administration** (menu en haut à droite).

Accès administrateur perdu ? Nomme un compte depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs personne@exemple.org
```

Le code d'installation (`__SETUP_CODE__`) ne sert que tant que l'instance n'a aucun administrateur.

### Connexion par le portail YunoHost

Une personne déjà connectée au portail YunoHost entre sans mot de passe : son compte est créé à sa première visite, puis elle crée une famille ou ouvre un lien d'invitation. Le compte choisi à l'installation (`__ADMIN__`) devient administrateur. Se déconnecter du portail ferme aussi la session Learn2Drive. Les comptes avec mot de passe restent possibles, ce qui convient aux enfants sans compte YunoHost.

L'application doit rester ouverte aux **visiteurs** pour que les liens d'invitation et les comptes avec mot de passe fonctionnent. Pour la réserver aux comptes du portail, retire les visiteurs de sa permission dans l'administration YunoHost.

### Mot de passe oublié

Learn2Drive n'envoie pas d'e-mails. Un parent crée un lien pour son enfant dans **Famille et accès**. Pour un parent, dans **Administration › Comptes**, « Lien de mot de passe » crée un lien valable 48 heures à transmettre à la personne. Depuis le serveur :

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs personne@exemple.org
```

### Données et sauvegardes

La base SQLite se trouve dans `__DATA_DIR__`. Les sauvegardes YunoHost l'incluent (copie cohérente prise sans arrêter le service). Le secret qui chiffre les clés API est conservé dans les réglages de l'application et suit les sauvegardes.

### Journaux

```bash
journalctl -u __APP__ -n 100
```
