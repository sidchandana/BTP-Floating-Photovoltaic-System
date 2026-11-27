@echo off
setlocal
cd /d "%~dp0"
if not exist "fpv_monthly_forcing.csv" (
  echo Missing fpv_monthly_forcing.csv in the case folder.
  pause
  exit /b 1
)
if not exist "fpv_parameters.csv" (
  echo Missing fpv_parameters.csv in the case folder.
  pause
  exit /b 1
)
if not exist "w2_ivf64_FPV_v372.exe" (
  echo Copy your rebuilt 64-bit FPV-enabled v372 executable here as:
  echo w2_ivf64_FPV_v372.exe
  pause
  exit /b 1
)
"..\..\executables\w2 preprocessor\preW2-37_64.exe"
if errorlevel 1 (
  echo The v372 preprocessor reported an error. Review its messages before running W2.
  pause
  exit /b 1
)
w2_ivf64_FPV_v372.exe
pause
