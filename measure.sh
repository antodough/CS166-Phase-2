#!/usr/bin/env bash
(
set -e
cd "$(dirname "${BASH_SOURCE[0]}")"
export PGHOST=localhost
export PGUSER="$USER"
export PGDATABASE="${PGDATABASE:-${USER}_phase2_test_DB}"
mkdir -p build
javac -d build originals/javaJDBC.java src/*.java tests/*.java
driver="/usr/share/java/postgresql.jar"
if [ ! -f "$driver" ]; then driver="lib/postgresql.jar"; fi
echo 'Running the two queries before and after indexes, five times per condition.'
if java -cp "build:$driver" PerformanceTest > performance_results 2>&1; then
    cat performance_results
    echo
    echo 'Average execution times:'
    grep '^AVERAGE:' performance_results
    echo
    echo 'Full execution plans and times are saved in performance_results.'
else
    cat performance_results
    exit 1
fi
)
