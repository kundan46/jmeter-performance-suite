#!/bin/bash

TEST_PLAN="test-plans/stress/stress_test.jmx"
RESULT="reports/results/stress_test.jtl"
REPORT="reports/html/stress-report"
PROPERTY="config/stress.properties"

# Ensure reports directory exists
mkdir -p reports/results reports/html

jmeter -n \
-t $TEST_PLAN \
-q $PROPERTY \
-l $RESULT \
-e -o $REPORT
