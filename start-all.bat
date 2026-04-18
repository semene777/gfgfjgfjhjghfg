@echo off
echo Starting Nivelir Project...
echo.

echo [1/2] Starting Telegram Bot Server...
start "Telegram Bot" cmd /k "cd server && npm start"

timeout /t 3 /nobreak > nul

echo [2/2] Starting Frontend...
start "Frontend" cmd /k "npm run dev"

echo.
echo ✅ All services started!
echo.
echo Frontend: http://localhost:5173
echo Bot Server: http://localhost:3001
echo.
echo Press any key to exit...
pause > nul
