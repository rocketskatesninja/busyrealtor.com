#!/usr/bin/env bash
#
# Hand the app's writable folders back to the account the app runs as.
#
#   ./scripts/fix-permissions.sh
#
# On our servers PHP, the queue worker and the scheduler all run as one dedicated
# account. It owns storage/ and bootstrap/cache, and both are closed to every other
# account on the machine. Only the public disk stays readable, because the web server
# serves those files itself through the public/storage link.
#
# A deploy runs as the deploying user, so the views, caches and folders it creates are
# that user's. deploy.sh runs this last; run it too after working in the tree by hand
# (artisan, the test suite), or the app meets files it cannot rewrite.
#
# A stock install runs as the web server's own user and has no such account. There is
# nothing to hand back then, and this does nothing.

set -euo pipefail

cd "$(dirname "$0")/.."

APP_USER=${APP_USER:-busyrealtor}

if ! id "$APP_USER" > /dev/null 2>&1; then
    echo "no '$APP_USER' account on this machine; nothing to do"
    exit 0
fi

sudo -n chown -R "$APP_USER:$APP_USER" storage bootstrap/cache
sudo -n chmod -R ug+rwX,o-rwx storage bootstrap/cache
sudo -n find storage bootstrap/cache -type d -exec chmod g+s {} +

# The web server reaches the uploads through public/storage: it needs to pass through
# storage/ and storage/app, and to read the public disk. Nothing else.
sudo -n chmod o+x storage storage/app
sudo -n chmod -R o+rX storage/app/public

# The secrets file: the deploying user owns it, the app's account reads it.
sudo -n chgrp "$APP_USER" .env
sudo -n chmod 640 .env

echo "storage/ and bootstrap/cache belong to $APP_USER; .env is readable by it alone"
