@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "$q=[string][char]34; $f=@(Get-ChildItem -LiteralPath media -File | Where-Object { $_.Extension -match '^\.(jpe?g|png|gif|webp|mp4|webm|mov|m4v)$' -and $_.Name -notlike '*Opera*GX*' } | ForEach-Object { $q + 'media/' + [uri]::EscapeDataString($_.Name) + $q }); Set-Content -Encoding ASCII medias.js ('window.MEDIAS=[' + ($f -join ',') + '];'); Write-Host ($f.Count.ToString() + ' fichiers ajoutes')"
pause
