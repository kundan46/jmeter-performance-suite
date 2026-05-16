#!/bin/bash

TEST_PLAN="test-plans/load/baseline_load.jmx"
RESULT="reports/results/load_test.jtl"
REPORT="reports/html/load-report"
PROPERTY="config/dev.properties"

jmeter -n \
-t $TEST_PLAN \
-q $PROPERTY \
-l $RESULT \
-e -o $REPORT
