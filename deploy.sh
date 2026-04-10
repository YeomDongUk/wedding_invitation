#!/bin/bash
set -e

JS="site/js/guest-book.js"

if [ "$1" = "dev" ]; then
  sed -i '' "s/var TABLE = 'messages';/var TABLE = 'messages_dev';/" "$JS"
  firebase hosting:channel:deploy dev
elif [ "$1" = "prod" ]; then
  sed -i '' "s/var TABLE = 'messages_dev';/var TABLE = 'messages';/" "$JS"
  firebase deploy --only hosting
  # 배포 후 다시 dev로 복원
  sed -i '' "s/var TABLE = 'messages';/var TABLE = 'messages_dev';/" "$JS"
else
  echo "Usage: ./deploy.sh [dev|prod]"
  exit 1
fi
