@echo off
title ROLLBACK Centro de Mando  a  version estable (v9)
cd /d "%~dp0"
echo.
echo   Revirtiendo el Centro de Mando personal a la version estable v9 (stable-cmp-v9)...
echo.
git fetch origin
git pull --rebase origin master
git checkout stable-cmp-v9 -- index.html sw.js
git commit -m "ROLLBACK CMP a version estable stable-cmp-v9" || echo   (ya estaba en la version estable, sin cambios)
git push origin master
echo.
echo   Listo. El Centro de Mando volvio a la version estable. Recarga la app (F5).
echo.
pause
