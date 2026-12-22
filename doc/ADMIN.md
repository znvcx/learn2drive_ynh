### Settings

Everything specific to Learn2Drive (shared AI key, registrations, daily quota, monthly budget, accounts) is managed in the app itself, under **Administration** (menu at the top right).

Lost administrator access? Promote an account from the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/make-admin.mjs person@example.org
```

The setup code (`__SETUP_CODE__`) only works while the instance has no administrator.

### YunoHost portal login

Someone already logged in to the YunoHost portal enters without a password: their account is created on their first visit, then they create a family or open an invitation link. The user chosen at install (`__ADMIN__`) becomes administrator. Logging out of the portal also closes the Learn2Drive session. Accounts with a password still work, which suits children without a YunoHost account.

The app must stay open to **visitors** for invitation links and password accounts to work. To reserve it for portal users, remove visitors from its permission in the YunoHost administration.

### Forgotten password

Learn2Drive sends no email. A parent creates a link for their child in **Famille et accès**. For a parent, in **Administration › Accounts**, "Lien de mot de passe" creates a link valid for 48 hours to pass on to the person. From the server:

```bash
cd __INSTALL_DIR__ && sudo -u __APP__ __NODEJS_DIR__/node --env-file=.env --disable-warning=ExperimentalWarning scripts/reset-link.mjs person@example.org
```

### Data and backups

The SQLite database lives in `__DATA_DIR__`. YunoHost backups include it (a consistent copy is taken without stopping the service). The secret that encrypts API keys is stored in the app settings and travels with backups.

### Logs

```bash
journalctl -u __APP__ -n 100
```
