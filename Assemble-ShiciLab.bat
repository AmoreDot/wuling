@echo off
setlocal
cd /d "%~dp0"
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $target=[IO.File]::Create('ShiciLab.zip.tmp'); try { foreach($p in 'ShiciLab.zip.part1','ShiciLab.zip.part2'){ $src=[IO.File]::OpenRead($p); try {$src.CopyTo($target)} finally {$src.Dispose()} } } finally {$target.Dispose()}; if((Get-FileHash -Algorithm SHA256 'ShiciLab.zip.tmp').Hash -ne '8C655C7216ADD79FA0D85A171E64B92B72069F6F394DF4754BADA38D21F24F68'){throw 'Checksum mismatch'}; Move-Item -Force 'ShiciLab.zip.tmp' 'ShiciLab.zip'"
if errorlevel 1 (echo Assembly failed. & pause & exit /b 1)
echo ShiciLab.zip is ready.
pause
