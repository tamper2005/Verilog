@echo off
rem Compile and simulate every .v / .sv file in one circuit folder.
rem Usage:  run.bat combinational\03_full_adder
rem         run.bat combinational\03_full_adder wave     (also opens GTKWave)
if "%~1"=="" (
  echo Usage: run.bat ^<circuit-folder^> [wave]
  exit /b 1
)
setlocal enabledelayedexpansion
pushd "%~1" || exit /b 1
set FILES=
for %%f in (*.v *.sv) do set FILES=!FILES! "%%f"
iverilog -g2012 -s tb -o sim !FILES!
if errorlevel 1 (
  popd
  exit /b 1
)
vvp -n sim
if /i "%~2"=="wave" start "" gtkwave wave.vcd
popd
