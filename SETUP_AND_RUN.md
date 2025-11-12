# MultiSender Project Setup and Run Guide

This document provides comprehensive instructions to set up and run the MultiSender blockchain project.

## Prerequisites

- [Node.js](https://nodejs.org/) (v14 or later)
- [npm](https://www.npmjs.com/) (comes with Node.js)
- A web browser with [MetaMask](https://metamask.io/) extension installed

## Project Structure

- `index.html` - Homepage
- `dashboard.html` - Dashboard for sending ETH to multiple addresses
- `faq.html` - Frequently asked questions
- `contact.html` - Contact page
- `js/wallet.js` - Common wallet connection functionality
- `contracts/Multisender.sol` - Smart contract for batch sending ETH

## Setup Instructions

### 1. Install Dependencies

Open a terminal in the project root directory and run:

```bash
npm install
```

This will install all the required dependencies including Hardhat and Ethers.js.

### 2. Start Local Blockchain

Start a local Hardhat blockchain node:

```bash
npx hardhat node
```

Keep this terminal running. The local blockchain will be available at `http://127.0.0.1:8545/`.

### 3. Deploy Smart Contract

Open a new terminal in the project root directory and deploy the smart contract to the local blockchain:

```bash
npx hardhat run scripts/deploy.js --network localhost
```

This will deploy the MultiSender contract to your local blockchain.

### 4. Start Web Server

In the same terminal or a new one, start a local web server to serve the HTML files:

```bash
npx http-server -p 8000
```

The website will be available at `http://localhost:8000`.

## Connecting MetaMask

1. Open MetaMask in your browser
2. Add a new network with the following details:
   - Network Name: Hardhat Local
   - RPC URL: http://127.0.0.1:8545/
   - Chain ID: 31337
   - Currency Symbol: ETH

3. Import one of the accounts from the Hardhat node using its private key (these are displayed when you start the Hardhat node)

## Using the Application

1. Navigate to `http://localhost:8000` in your browser
2. Connect your MetaMask wallet using the "Connect Wallet" button
3. Use the dashboard to send ETH to multiple addresses at once

## Features

- **Wallet Connection**: Persistent wallet connection across all pages
- **Batch Send ETH**: Send ETH to multiple addresses in a single transaction
- **Dashboard**: User-friendly interface for managing transactions
- **FAQ**: Common questions and answers about the application

## Troubleshooting

- If you encounter issues with wallet connection, ensure MetaMask is properly configured for the local network
- If transactions fail, check that you have sufficient ETH in your account for the transaction amount plus gas fees
- For contract-related errors, check the console for detailed error messages

## All-in-One Run Command

If you want to run all the necessary commands in sequence, you can use the following script (save as `run.bat` for Windows or `run.sh` for Linux/Mac):

### For Windows (run.bat):
```batch
@echo off
echo Installing dependencies...
npm install

echo Starting Hardhat node in a new window...
start cmd /k "npx hardhat node"

echo Waiting for node to start...
timeout /t 5

echo Deploying contract...
npx hardhat run scripts/deploy.js --network localhost

echo Starting web server...
npx http-server -p 8000
```

### For Linux/Mac (run.sh):
```bash
#!/bin/bash
echo "Installing dependencies..."
npm install

echo "Starting Hardhat node in a new terminal..."
gnome-terminal -- npx hardhat node

echo "Waiting for node to start..."
sleep 5

echo "Deploying contract..."
npx hardhat run scripts/deploy.js --network localhost

echo "Starting web server..."
npx http-server -p 8000
```

Make the script executable (Linux/Mac only):
```bash
chmod +x run.sh
```

Then run it with `./run.sh` (Linux/Mac) or `run.bat` (Windows).