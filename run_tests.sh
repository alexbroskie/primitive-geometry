#!/usr/bin/env bash

# Exit on unhandled errors, but we want to run all suites and collect failures,
# so we DON'T use `set -e`. We'll track failure manually.
set -u

FAILED=0

echo "============================================"
echo "================VECTOR TESTS================"
echo "============================================"
python3 -m unittest -v tests/vector_test.py
if [ $? -ne 0 ]; then FAILED=1; fi

echo "============================================="
echo "================GEOMATH TESTS================"
echo "============================================="
python3 -m unittest -v tests/geomath_test.py
if [ $? -ne 0 ]; then FAILED=1; fi

echo "=============================================="
echo "================RECTANGLE TESTS==============="
echo "=============================================="
python3 -m unittest -v tests/rectangle_test.py
if [ $? -ne 0 ]; then FAILED=1; fi

echo "============================================"
echo "=================SQUARE TESTS==============="
echo "============================================"
python3 -m unittest -v tests/square_test.py
if [ $? -ne 0 ]; then FAILED=1; fi

echo "=============================================="
echo "=================TESTS FINISHED==============="
echo "=============================================="

if [ "$FAILED" -eq 1 ]; then
    echo "One or more test suites FAILED."
    exit 1
else
    echo "All test suites passed."
    exit 0
fi