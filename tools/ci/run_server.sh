#!/bin/bash
set -euo pipefail

MAP=$1

echo Testing $MAP

tools/deploy.sh ci_test
mkdir ci_test/data

#set the map
cp maps/$MAP.json ci_test/data/next_map.json
cp maps/templates/space.json ci_test/data/next_ship.json

PARAMS="log-directory=ci"
# Unset means yes, so a run outside CI still tests everything
if [ "${RUN_AI_SUITE:-true}" != "true" ]; then
    PARAMS="$PARAMS&skip-ai-suite=1"
fi

cd ci_test
DreamDaemon colonialmarines.dmb -close -trusted -verbose -params "$PARAMS"
cd ..
cat ci_test/data/logs/ci/clean_run.lk
