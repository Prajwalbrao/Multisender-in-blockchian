/**
 * MultiSender Project Entry Point
 * 
 * This file serves as the main entry point for the MultiSender project.
 * It provides a simple way to start the project using Node.js.
 */

const { execSync, spawn } = require('child_process');
const path = require('path');
const os = require('os');

console.log('MultiSender Project Launcher');
console.log('============================');

// Function to check if a command exists
function commandExists(command) {
  try {
    if (os.platform() === 'win32') {
      execSync(`where ${command}`, { stdio: 'ignore' });
    } else {
      execSync(`which ${command}`, { stdio: 'ignore' });
    }
    return true;
  } catch (e) {
    return false;
  }
}

// Check for required dependencies
if (!commandExists('node')) {
  console.error('Error: Node.js is not installed. Please install Node.js and try again.');
  process.exit(1);
}

if (!commandExists('npm')) {
  console.error('Error: npm is not installed. Please install npm and try again.');
  process.exit(1);
}

// Main function to run the project
async function runProject() {
  try {
    console.log('\n1. Installing dependencies...');
    execSync('npm install', { stdio: 'inherit' });
    
    console.log('\n2. Starting Hardhat node...');
    const hardhatNode = spawn('npx', ['hardhat', 'node'], { 
      stdio: 'pipe',
      detached: true
    });
    
    // Log output from hardhat node
    hardhatNode.stdout.on('data', (data) => {
      console.log(`Hardhat: ${data}`);
    });
    
    hardhatNode.stderr.on('data', (data) => {
      console.error(`Hardhat Error: ${data}`);
    });
    
    // Wait for the node to start
    console.log('Waiting for Hardhat node to start...');
    await new Promise(resolve => setTimeout(resolve, 5000));
    
    console.log('\n3. Deploying contract...');
    execSync('npx hardhat run scripts/deploy.js --network localhost', { stdio: 'inherit' });
    
    console.log('\n4. Starting web server...');
    console.log('The website will be available at http://localhost:8080');
    console.log('Press Ctrl+C to stop the server');
    
    const httpServer = spawn('npx', ['http-server', '-p', '8080'], { stdio: 'inherit' });
    
    // Handle cleanup when the process is terminated
    process.on('SIGINT', () => {
      console.log('\nShutting down...');
      if (hardhatNode.pid) {
        process.kill(-hardhatNode.pid);
      }
      if (httpServer.pid) {
        process.kill(httpServer.pid);
      }
      process.exit(0);
    });
    
  } catch (error) {
    console.error('Error running project:', error.message);
    process.exit(1);
  }
}

// Run the project
runProject();