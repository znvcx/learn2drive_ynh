#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# Installe les dépendances Node.js de Learn2Drive (sans les outils de développement).
_learn2drive_npm_install() {
    pushd "$install_dir" >/dev/null
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev --no-audit --no-fund --cache="$install_dir/.npm-cache"
    ynh_safe_rm "$install_dir/.npm-cache"
    popd >/dev/null
}

# Écrit le fichier .env lu par le service à partir des réglages de l'application.
_learn2drive_write_env() {
    ynh_config_add --template="env" --destination="$install_dir/.env"
    chmod 400 "$install_dir/.env"
    chown "$app:$app" "$install_dir/.env"
}

# Copie cohérente de la base SQLite, service démarré (utilisée par la sauvegarde).
_learn2drive_db_snapshot() {
    if [ -f "$data_dir/learn2drive.db" ]; then
        ynh_safe_rm "$data_dir/learn2drive.snapshot.db"
        sqlite3 "$data_dir/learn2drive.db" ".backup '$data_dir/learn2drive.snapshot.db'"
        chown "$app:$app" "$data_dir/learn2drive.snapshot.db"
    fi
}

# Après une restauration : la copie cohérente remplace la base et ses journaux.
_learn2drive_db_from_snapshot() {
    if [ -f "$data_dir/learn2drive.snapshot.db" ]; then
        mv -f "$data_dir/learn2drive.snapshot.db" "$data_dir/learn2drive.db"
        ynh_safe_rm "$data_dir/learn2drive.db-wal"
        ynh_safe_rm "$data_dir/learn2drive.db-shm"
    fi
}
