#!/bin/sh
# Aggiunge la traduzione italiana al modulo Refresh di FreeScout.
# Da rieseguire dopo ogni aggiornamento di Refresh:  sh applica.sh
set -e
cd "$(dirname "$0")"
D=/data/Modules/Refresh/Resources/lang
sudo docker exec freescout test -d "$D" || { echo "Refresh non è installato"; exit 1; }
sudo docker exec freescout mkdir -p "$D/it"
sudo docker cp lang/it.json freescout:"$D/it.json"
sudo docker cp lang/it/labels.php freescout:"$D/it/labels.php"
sudo docker exec freescout sh -c "chown -R \"\$(stat -c %u:%g /data/Modules)\" $D && chmod 644 $D/it.json $D/it/labels.php"
sudo docker exec -u nginx freescout php /www/html/artisan freescout:clear-cache
echo "Traduzione italiana applicata"
