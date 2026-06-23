@echo off
REM Klik dua kali file ini DARI DALAM folder cinetra, atau jalankan di Command Prompt.
echo ^>^> Inisialisasi git...
git init
git add .
git commit -m "UAS Lab Pengembangan Aplikasi Mobile - Cinetra"
git branch -M main

echo ^>^> Menyetel remote ke repo GitHub Anda...
git remote remove origin 2>nul
git remote add origin https://github.com/winsonlee765-sketch/UAS-Lab-Mobdev.git

echo ^>^> Push ke GitHub (akan diminta login/token)...
git push -u origin main

echo ^>^> Selesai! Cek: https://github.com/winsonlee765-sketch/UAS-Lab-Mobdev
pause
