#!/usr/bin/env bash
(
set -e
cd "$(dirname "${BASH_SOURCE[0]}")"
export PGHOST=localhost
export PGUSER="$USER"
export PGDATABASE="${PGDATABASE:-${USER}_phase2_test_DB}"
if [ "$PGDATABASE" != "${USER}_phase2_test_DB" ]; then
    echo 'Tests use the sample database named after your account: netid_phase2_test_DB.'
    exit 1
fi
if [ -f db.properties ]; then
    echo 'A db.properties file overrides the connection. Move it aside before testing.'
    exit 1
fi
mkdir -p build
javac -d build originals/javaJDBC.java src/*.java tests/*.java
driver="/usr/share/java/postgresql.jar"
if [ ! -f "$driver" ]; then driver="lib/postgresql.jar"; fi
java -cp "build:$driver" IntegrationTest --test-database-only
java -cp "build:$driver" ProposalTest --test-database-only
java -Djava.awt.headless=true -cp "build:$driver" ConsoleTest --test-database-only
(
    export PGHOST=127.0.0.1
    export PGPORT=1
    java -cp "build:$driver" ConnectionFailureTest --unreachable-test-server
)
echo 'All terminal tests passed.'
)
