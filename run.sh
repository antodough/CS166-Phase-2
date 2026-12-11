#!/usr/bin/env bash
(
set -e
cd "$(dirname "${BASH_SOURCE[0]}")"
export PGHOST=localhost
export PGUSER="$USER"
export PGDATABASE="${PGDATABASE:-${USER}_phase2_test_DB}"
bash compile.sh
driver="/usr/share/java/postgresql.jar"
if [ ! -f "$driver" ]; then driver="lib/postgresql.jar"; fi
java -Djava.awt.headless=true -cp "build:$driver" Phase2Console
)
