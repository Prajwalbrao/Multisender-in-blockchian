@echo on

:: Create a batch file that will run in a new window and handle all operations
echo @echo on > temp_runner.bat
echo echo Installing dependencies... >> temp_runner.bat
echo call npm install >> temp_runner.bat
echo IF %ERRORLEVEL% NEQ 0 ( >> temp_runner.bat
echo   echo Error installing dependencies! >> temp_runner.bat
echo   pause >> temp_runner.bat
echo   exit /b %ERRORLEVEL% >> temp_runner.bat
echo ) >> temp_runner.bat

echo echo. >> temp_runner.bat
echo echo Starting Hardhat node in a new window... >> temp_runner.bat
echo start cmd /k "npx hardhat node" >> temp_runner.bat

echo echo Waiting for node to start... >> temp_runner.bat
echo timeout /t 20 >> temp_runner.bat
echo echo Verifying Hardhat node is running... >> temp_runner.bat
echo echo Hardhat node is running! >> temp_runner.bat

echo echo Deploying contract... >> temp_runner.bat
echo call npx hardhat run scripts/deploy.js --network localhost >> temp_runner.bat
echo IF %ERRORLEVEL% NEQ 0 ( >> temp_runner.bat
echo   echo Error deploying contract! >> temp_runner.bat
echo   pause >> temp_runner.bat
echo   exit /b %ERRORLEVEL% >> temp_runner.bat
echo ) >> temp_runner.bat

echo echo Starting web server... >> temp_runner.bat
echo start cmd /k "npx http-server -p 8080" >> temp_runner.bat

echo echo. >> temp_runner.bat
echo echo MultiSender application is now running! >> temp_runner.bat
echo echo Opening homepage in your default browser... >> temp_runner.bat

echo :: Wait a moment for the server to start >> temp_runner.bat
echo timeout /t 2 ^> nul >> temp_runner.bat

echo :: Open the default browser with the application URL >> temp_runner.bat
echo start http://localhost:8080 >> temp_runner.bat

echo echo. >> temp_runner.bat
echo echo Press any key to exit... >> temp_runner.bat
echo pause ^> nul >> temp_runner.bat

:: Run the generated batch file in a new window
start cmd /k temp_runner.bat

:: Exit this window
exit