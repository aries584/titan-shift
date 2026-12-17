$ErrorActionPreference="Stop"
Set-Location $PSScriptRoot
$env:Path="C:\msys64\clang64\bin;"+$env:Path
New-Item -ItemType Directory -Force release | Out-Null
"EXPORTS`nDirectInput8Create=ProxyDirectInput8Create" | Set-Content release/alias.def -Encoding ascii
windres src/version.rc -O coff -o release/ver.o
if($LASTEXITCODE){throw "Resource compile failed"}
clang++ -std=c++17 -fms-extensions -mcx16 -DTITAN_RELEASE -O2 -shared -static src/dllmain.cpp release/alias.def release/ver.o -o release/TitanShift.asi -luser32 -lgdi32 -lpsapi -lwinmm
if($LASTEXITCODE){throw "Build failed"}
