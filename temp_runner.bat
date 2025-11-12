@echo on 
echo Installing dependencies... 
call npm install 
IF 0 NEQ 0 ( 
  echo Error installing dependencies! 
  pause 
  exit /b 0 
) 
echo. 
echo Starting Hardhat node in a new window... 
start cmd /k "npx hardhat node" 
echo Waiting for node to start... 
timeout /t 20 
echo Verifying Hardhat node is running... 
echo Hardhat node is running! 
echo Deploying contract... 
call npx hardhat run scripts/deploy.js --network localhost 
IF 0 NEQ 0 ( 
  echo Error deploying contract! 
  pause 
  exit /b 0 
) 
echo Starting web server... 
start cmd /k "npx http-server -p 8080" 
echo. 
echo MultiSender application is now running! 
echo Opening homepage in your default browser... 
:: Wait a moment for the server to start 
timeout /t 2 > nul 
:: Open the default browser with the application URL 
start http://localhost:8080 
echo. 
echo Press any key to exit... 
pause > nul 
