# DEVCON x Sui Move Smart Contracts Code Camp
## Level 2 — Workshop Guide & Project Documentation

---

## Project Overview

**Project Name:**  
Sui Move Smart Contracts Portfolio – Level 2

**Project Description:**  
An advanced Web3 portfolio project built for the **DEVCON x Sui Move Smart Contracts Code Camp**. It evolves the Level 1 static portfolio into a fully interactive **blockchain-powered dApp** using the **Sui Testnet** and **Move smart contracts**.

This project demonstrates:
- A responsive React frontend with live wallet connectivity
- A password-protected Admin CMS dashboard for on-chain updates
- Move smart contract interaction for reading and writing portfolio data
- Practical Web3 transaction signing, gas estimation, and state management

---

## Live Demo

- **Public Portfolio:** https://sui-folio.netlify.app
- **Admin CMS Dashboard:** https://sui-folio.netlify.app/cms-admin
- **Sample Repository:** https://github.com/ldcasilang/DEVCONSUI_MoveCodeCamp2026_Level2

---

## Quick Start (Frontend Only)

If you just want to run the frontend:

```bash
cd portfolio_frontend
npm install
npm run dev
```

Then open `http://localhost:5173` in your browser.

---

## Project Structure

```
DEVCONSUI_MoveCodeCamp2026_Level2/
├── portfolio_contract/          # Move smart contract
│   ├── Move.toml               # Package configuration
│   ├── sources/
│   │   └── portfolio.move      # Main Move contract
│   └── tests/
│       └── portfolio_contract_tests.move
│
└── portfolio_frontend/         # React frontend
    ├── public/
    │   ├── profile.png         # Your profile photo (replace this)
    │   ├── sui-logo.png
    │   ├── devcon.png
    │   └── sui.svg
    │
    ├── src/
    │   ├── App.tsx
    │   ├── App.css
    │   ├── main.tsx
    │   ├── constants.ts        # Update TESTNET_PORTFOLIO_ID here
    │   └── views/
    │       ├── PortfolioView.tsx
    │       └── AdminView.tsx
    │
    ├── index.html
    ├── package.json
    ├── tailwind.config.js
    └── vite.config.ts
```

---

## Features

- **Public Portfolio View** — Reads live on-chain data; displays name, course, school, skills, and social links
- **Admin CMS Dashboard** — Password-protected editor for updating portfolio content
- **Wallet Integration** — Connect with Slush (or any Sui-compatible) wallet; shows balance and address
- **On-Chain Transactions** — Create or update portfolio objects directly on the Sui Testnet
- **Move Smart Contracts** — Educational section explaining Sui and the Move language

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React + TypeScript + Vite |
| Styling | Tailwind CSS |
| Blockchain | Sui Testnet |
| Smart Contract | Move Language |
| Wallet | Slush Wallet (Sui-compatible) |
| Hosting | Vercel / Netlify |

---

## Resources

| Resource | Link |
|---|---|
| Sui Official Docs | https://docs.sui.io |
| Sui Testnet Faucet | https://faucet.sui.io |
| Slush Wallet Extension | https://chromewebstore.google.com/detail/opcgpfmipidbgpenhmajoajpbobppdil |
| GitHub | https://github.com |
| Vercel | https://vercel.com |
| Netlify | https://netlify.com |

---

## Welcome

Welcome to **Level 2** of the **DEVCON x Sui Move Smart Contracts Code Camp!**

In this session, you will evolve your Level 1 static portfolio into a **fully interactive blockchain dApp**. By the end of the workshop, you will have a live website where you can connect your wallet, sign on-chain transactions, and update your portfolio data stored on the Sui blockchain — all through a secure admin dashboard you built yourself.

This level assumes you have already completed Level 1 and have your Sui wallet set up.

---

## What is Level 2?

Level 2 adds an **on-chain CMS (Content Management System)** to your portfolio. Instead of hardcoding your information, you will:
- Deploy a Move smart contract that stores your portfolio as a mutable Sui object
- Connect a wallet through the browser
- Use a password-protected admin dashboard to send update transactions
- See your changes reflected live on the public portfolio view

---

## Pre-Installation Notice (Partner Schools)

If you are attending at a **partner school workstation**, the core tools (WSL, Ubuntu, and Sui CLI) are already pre-installed. Skip to **Step 1: Account Preparation** and proceed from there.

---

## Step 1 — Account Preparation

> No terminal commands in this step.

If you are new to web development, you will need two accounts to manage your project:

| Account | Purpose | Link |
|---|---|---|
| **GitHub** | Store and manage your project files | https://github.com |
| **Vercel / Netlify** | Host your live website | https://vercel.com |

**Action:** Create or sign in to your GitHub account first. Then go to Vercel (or Netlify) and sign in **using your GitHub account** — this connects them automatically.

---

## Step 2 — Environment Verification

> Run these commands in your **Ubuntu (WSL) terminal**.

Your core tools (WSL, Ubuntu, and Rust) are assumed to be pre-installed. Verify your setup before continuing:

```bash
sui --version
node --version
git --version
```

All three should print a version number. If any is missing, refer to the official Sui install guide:  
https://docs.sui.io/guides/developer/getting-started/sui-install

Also ensure you have a **stable internet connection** — you will be interacting with the Sui Testnet throughout this workshop.

---

## Step 3 — Fork and Clone the Repository

> Run the clone command in your **Ubuntu (WSL) terminal**.

### Fork on GitHub

1. Go to: https://github.com/ldcasilang/DEVCONSUI_MoveCodeCamp2026_Level2
2. Click **Fork** (top-right corner)
3. In **Repository name**, add your surname at the end:
   ```
   DEVCONSUI_MoveCodeCamp2026_Level2_YourSurname
   ```
4. Click **Create fork**
5. Click the **Code** button and copy the repository URL

### Clone to Your Computer

In your **Ubuntu (WSL) terminal**, run:

```bash
git clone https://github.com/your-username/DEVCONSUI_MoveCodeCamp2026_Level2_YourSurname.git
```

Navigate into the project folder:

```bash
cd DEVCONSUI_MoveCodeCamp2026_Level2_YourSurname
```

Open the project in VS Code:

```bash
code .
```

> This opens the entire project in VS Code. You will do all your editing here.

---

## Step 4 — Slush Wallet Setup & Testnet Configuration

> Run frontend commands in your **Ubuntu (WSL) terminal**.

### Install the Slush Wallet

Install the **Slush Wallet** browser extension (Sui-compatible):  
https://chromewebstore.google.com/detail/opcgpfmipidbgpenhmajoajpbobppdil

Import your wallet using the **12-word Secret Recovery Phrase** from your Level 1 account.

> If you do not have a Level 1 account, create a new wallet through the extension and save your recovery phrase somewhere safe.

### Switch to Testnet

In your Ubuntu (WSL) terminal, run these two commands one at a time:

```bash
sui client new-env --alias testnet --rpc https://fullnode.testnet.sui.io:443
```

```bash
sui client switch --env testnet
```

Confirm the switch:

```bash
sui client active-env
```

It should print `testnet`.

### Preview the Frontend on Testnet

Navigate to the frontend directory and start the development server:

```bash
cd portfolio_frontend
npm install
npm run dev
```

Open your browser and go to:

```
http://localhost:5173
```

You should see your Level 2 portfolio loading data from the Testnet.

> Press `Ctrl + C` in the terminal when you are done previewing.

---

## Step 5 — Admin CMS Workflow

> All actions in this step are performed in the **browser**.

This is the core feature of Level 2 — a secure dashboard for editing your on-chain portfolio.

### Access the Admin Dashboard

1. In your browser, go to:
   ```
   http://localhost:5173/cms-admin
   ```
2. Enter the admin password when prompted:
   ```
   Movecodecampexercise!
   ```
3. Click the **Connect Wallet** button in the header
4. Approve the connection in your **Slush Wallet** extension

### Edit and Submit Your Portfolio

1. Fill in or update the form fields:
   - Full Name
   - Course / Degree
   - School / University
   - About Me
   - LinkedIn URL
   - GitHub URL
   - Skills (exactly 5 required)
2. Click **Update Portfolio on Blockchain** (or **Create Portfolio** on first run)
3. Your Slush Wallet will pop up — click **Approve** to sign the transaction
4. Wait for the confirmation toast to appear

### Verify the Update

Navigate back to:
```
http://localhost:5173
```

Your updated information should now appear in the public portfolio view, loaded live from the blockchain.

---

## Step 6 — Run the Frontend

> Run all commands in your **Ubuntu (WSL) terminal**.

If you closed the dev server, restart it:

```bash
cd portfolio_frontend
npm install
npm run dev
```

Open your browser and go to:

```
http://localhost:5173
```

Verify that the public portfolio view displays your updated on-chain data correctly.

> Press `Ctrl + C` when done.

---

## Step 7 — Push Your Changes to GitHub

> Run all commands in your **Ubuntu (WSL) terminal** from the project root.

Navigate to the project root if needed:

```bash
cd ..
```

Confirm you are in the right place:

```bash
git remote -v
```

Stage, commit, and push:

```bash
git add .
git commit -m "Updated Level 2 Portfolio via CMS"
git push origin main
```

### If Git Asks for Username and Password

Enter your GitHub username. For the password, use a **Personal Access Token**:

1. Go to: https://github.com/settings/tokens
2. Click **Generate new token** → **Generate new token (classic)**
3. Token name: `Git-Push-Token`
4. Under **Select scopes**, check **repo**
5. Click **Generate token**
6. Copy the token and paste it as your password

> Save this token somewhere safe — GitHub only shows it once.

---

## Step 8 — Frontend Deployment

> No terminal commands in this step.

### Deploy to Vercel

1. Go to https://vercel.com and log in with your GitHub account
2. Click **Add New Project**
3. Find your forked repository and click **Import**
4. Under **Root Directory**, click **Edit** and select `portfolio_frontend`
5. Rename the project — replace the last word with your surname:
   ```
   devconsui-move-code-camp2026-level2-YourSurname
   ```
6. Under **Build Command**, set: `npm run build`
7. Click **Deploy**

### Deploy to Netlify (Alternative)

1. Go to https://netlify.com and log in with your GitHub account
2. Click **Add new site** → **Import an existing project**
3. Select your forked repository
4. Set **Base directory** to `portfolio_frontend`
5. Set **Build command** to `npm run build`
6. Set **Publish directory** to `portfolio_frontend/dist`
7. Click **Deploy site**
8. Rename the site to include your surname

### Save Your Live URL

Copy your deployed URL (e.g., `https://your-project.vercel.app`). Then:

1. Go to your **forked GitHub repository**
2. Click the **gear icon** next to **About**
3. Paste your URL into the **Website** field
4. Click **Save changes**

---

## Step 9 — Hackathon Announcements

Congratulations on completing Level 2!

Keep building and stay involved in the Sui ecosystem through these platforms:

| Platform | Link |
|---|---|
| **DeepSurge** | https://deepsurge.xyz/hackathons/49d6ffaf-6b43-4641-9865-1ac22964de09 |
| **FirstBlood** | http://firstblood.firstmovers.io |

These are the primary hubs for Sui builders to showcase projects, compete in hackathons, and access global bounties.

---

## Step 10 — Submit on DeepSurge

Submit your completed Level 2 project on **DeepSurge** — the official platform for this Code Camp.

1. Go to: https://deepsurge.xyz/hackathons/49d6ffaf-6b43-4641-9865-1ac22964de09
2. Log in or create a DeepSurge account
3. Click **Submit Project**
4. Fill in the required fields:

| Field | What to provide |
|---|---|
| Project Name | Your portfolio project name |
| GitHub Repository | Your public fork link |
| Live Demo URL | Your deployed Vercel or Netlify URL |
| Active Sui Address | The Testnet address you used for deployment |
| Description | Brief description of what you built in Level 2 |

5. Click **Submit** to finalize your entry

> Make sure your GitHub repository is set to **Public** and your live URL is accessible before submitting.

---

## Quick Reference: Command Cheat Sheet

All commands below are run in the **Ubuntu (WSL) terminal** unless noted.

| What it does | Command |
|---|---|
| Check Sui version | `sui --version` |
| Check Node version | `node --version` |
| Check Git version | `git --version` |
| View wallet addresses | `sui client addresses` |
| Get active wallet address | `sui client active-address` |
| Check SUI balance | `sui client balance` |
| Switch to testnet | `sui client switch --env testnet` |
| Check active environment | `sui client active-env` |
| Build smart contract | `sui move build` |
| Run Move tests | `sui move test` |
| Publish smart contract | `sui client publish` |
| Clear Move cache | `rm -rf ~/.move` |
| Install frontend deps | `npm install` |
| Run frontend locally | `npm run dev` |
| Build frontend for prod | `npm run build` |
| Stage all changes | `git add .` |
| Commit changes | `git commit -m "your message"` |
| Push to GitHub | `git push origin main` |
| List all key aliases | `sui keytool list` |

---

## Troubleshooting

**`sui` is not recognized**  
→ Open a new terminal and run `sui --version` again. If still missing, re-run the Sui installer and ensure `/usr/local/bin` is in your PATH.

**`sui move build` hangs for more than 2 minutes**  
→ Press `Ctrl + C`, then run `sui move build` again.

**Build error about `.move` cache**  
→ Run `rm -rf ~/.move` then build again.

**`npm install` fails**  
→ Make sure you are inside the `portfolio_frontend` folder. If you are in `portfolio_contract`, run `cd ../portfolio_frontend` first.

**Wallet does not connect on `/cms-admin`**  
→ Make sure the Slush Wallet extension is installed and unlocked. Try refreshing the page after unlocking.

**Admin password is rejected**  
→ The password is `Movecodecampexercise!` — copy and paste it exactly, including the exclamation mark.

**Portfolio does not update after transaction**  
→ Wait 5–10 seconds and refresh. The frontend polls the blockchain every 5 seconds. If still stale, click back to the portfolio page.

**Git asks for a password on push**  
→ Use a GitHub Personal Access Token as your password (see Step 7).

**Website shows old data after deployment**  
→ Re-run `git add .`, `git commit`, `git push`, then trigger a redeploy in Vercel or Netlify.
