$ErrorActionPreference = "Stop"

$cmake = (Get-Command cmake -ErrorAction SilentlyContinue).Source
if (!$cmake) {
    throw "CMake was not found on PATH"
}

& $cmake -S . -B build-vs2022 -G "Visual Studio 17 2022" -A x64
& $cmake --build build-vs2022 --config Release
& ".\build-vs2022\Release\core_smoke_test.exe"

