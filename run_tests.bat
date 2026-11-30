@echo off
setlocal

set FAILED=0

echo ============================================
echo ================VECTOR TESTS================
echo ============================================
python -m unittest -v tests/vector_test.py
if errorlevel 1 set FAILED=1

echo =============================================
echo ================GEOMATH TESTS================
echo =============================================
python -m unittest -v tests/geomath_test.py
if errorlevel 1 set FAILED=1

echo ===============================================
echo ================RECTANGLE TESTS================
echo ===============================================
python -m unittest -v tests/rectangle_test.py
if errorlevel 1 set FAILED=1

echo ============================================
echo =================SQUARE TESTS===============
echo ============================================
python -m unittest -v tests/square_test.py
if errorlevel 1 set FAILED=1

echo ==============================================
echo =================TESTS FINISHED===============
echo ==============================================

if %FAILED%==1 (
    echo One or more test suites FAILED.
    exit /b 1
) else (
    echo All test suites passed.
    exit /b 0
)