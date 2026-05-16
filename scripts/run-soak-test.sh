#!/bin/bash

TEST_PLAN="test-plans/soak/soak_test.jmx"
RESULT="reports/results/soak_test.jtl"
REPORT="reports/html/soak-report"
PROPERTY="config/soak.properties"

# Ensure reports directory exists
mkdir -p reports/results reports/html

jmeter -n \
-t $TEST_PLAN \
-q $PROPERTY \
-l $RESULT \
-e -o $REPORT
