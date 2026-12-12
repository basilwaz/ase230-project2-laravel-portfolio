#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
destination="$PWD/project2.zip"
stage=$(mktemp -d)
mkdir "$stage/project2"
cp -R README.md project2_rubric.md plan "$stage/project2/"
mkdir "$stage/project2/code" "$stage/project2/presentation"
cp -R code/{api-src,docker,docker-compose.yml,env.example,setup.sh,test_curl.sh} "$stage/project2/code/"
cp -R presentation/{content,layouts,static,github,gitignore,hugo.toml} "$stage/project2/presentation/"
cd "$stage"
zip -qrX project2.zip project2 -x '*/.*' '*/__MACOSX/*' '*/vendor/*' '*/node_modules/*'
unzip -tq project2.zip
if unzip -Z1 project2.zip | grep -E '/\.|__MACOSX'; then
    echo "Unexpected hidden path."
    exit 1
fi
cp project2.zip "$destination"
echo "Saved $destination"
