# 🏦 IDFC First Bank — Financial News Dashboard

<div align="center">

![IDFC First Bank](https://img.shields.io/badge/IDFC%20First%20Bank-News%20Dashboard-9C1D26?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik0xMiAyTDIgN2wxMCA1IDEwLTV6bTAgN0wyIDlsMTAgNSAxMC01ek0yIDE3bDEwIDUgMTAtNXoiLz48L3N2Zz4=)
![React](https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react)
![Node.js](https://img.shields.io/badge/Node.js-Express-339933?style=for-the-badge&logo=nodedotjs)
![Vite](https://img.shields.io/badge/Vite-Build%20Tool-646CFF?style=for-the-badge&logo=vite)

**A real-time financial news aggregation platform built for IDFC First Bank employees.**  
Live stock prices • IDFC-specific news • BFSI market data • Daily reports

</div>

---

## 📌 About The Project

The **IDFC First Bank Financial News Dashboard** is a full-stack web application that brings together real-time financial market data, BFSI news, and IDFC First Bank-specific news updates in one sleek, fast interface.

Built by a team of professionals during their time at IDFC First Bank, this platform is designed to keep banking professionals informed with:
- 📈 Live stock prices (IDFC First Bank, SENSEX, Bank NIFTY, and more)
- 📰 Real-time IDFC First Bank news via RSS aggregation
- 💰 Gold & Silver commodity prices in **Indian Rupees (₹)**
- 📊 AI Buy/Sell signals for top Indian stocks
- 🗞️ Daily curated financial report (printable PDF)

---

## 🖼️ Screenshots

> The dashboard features IDFC First Bank's brand **Maroon (#9C1D26)** color theme throughout.

| Feature | Description |
|---------|-------------|
| 🔴 **Maroon Navbar** | IDFC First Bank branded top bar with category navigation |
| 📊 **Live Ticker** | Scrolling real-time prices for stocks, gold, silver & USD/INR |
| 🗂️ **News Categories** | IDFC Daily, BFSI, Markets, Commodities, World, India, Sports |
| 📄 **Daily Report** | One-click printable financial digest |
| 🌙 **Dark Mode** | Full dark mode toggle |

---

## 🛠️ Tech Stack

### Frontend
| Technology | Purpose |
|-----------|---------|
| **React 19** | UI Framework |
| **Vite** | Build tool & dev server (HMR) |
| **Axios** | HTTP client for API calls |
| **Vanilla CSS** | Custom IDFC-branded stylesheet |
| **TradingView Widgets** | Live stock ticker & AI signals |

### Backend
| Technology | Purpose |
|-----------|---------|
| **Node.js** | Runtime environment |
| **Express.js** | REST API server |
| **Axios** | Fetching external news APIs |
| **Cheerio** | Web scraping (article images) |
| **rss-parser** | Parsing Bing News RSS feeds |

### Data Sources
| Source | Data |
|--------|------|
| **OK.surf API** | BFSI, Markets, World, India news |
| **Bing News RSS** | IDFC First Bank specific news, Sports, India |
| **TradingView** | Stock prices, Gold/Silver in ₹, USD/INR |

---

## 📁 Project Structure

```
idfc-news-dashboard/
├── 📁 frontend/               # React + Vite frontend
│   ├── 📁 src/
│   │   ├── 📁 components/
│   │   │   ├── Navbar.jsx         # Top navbar with category menu
│   │   │   ├── TickerTape.jsx     # Live scrolling stock prices
│   │   │   ├── NewsCard.jsx       # Individual news article card
│   │   │   ├── DailyReport.jsx    # Printable daily financial report
│   │   │   └── StockSuggestions.jsx # AI Buy/Sell signal widgets
│   │   ├── 📁 pages/
│   │   │   └── Dashboard.jsx      # Main news grid page
│   │   ├── 📁 services/
│   │   │   └── api.js             # Backend API calls
│   │   ├── App.jsx                # Root app component
│   │   ├── App.css                # Main stylesheet (IDFC theme)
│   │   └── index.css              # Base CSS reset
│   └── index.html                 # HTML entry point
│
├── 📁 backend/                # Node.js + Express backend
│   ├── server.js              # Main server (all API routes)
│   └── package.json
│
├── run-dev.bat                # 🚀 One-click development launcher
├── run-prod.bat               # 🏁 Production build launcher
├── .gitignore
├── IDFC_Project_Report_For_HOD.html   # Project report for HOD
└── README.md
```

---

## ⚡ Getting Started

### Prerequisites
Make sure you have installed:
- [Node.js](https://nodejs.org/) (v18 or higher)
- [Git](https://git-scm.com/)

### 🖥️ Run Locally (Development Mode)

**Option 1 — Double-click the batch file (Easiest)**
```
Double-click run-dev.bat in the project folder
```
This automatically:
1. Installs all dependencies
2. Starts the backend on **http://localhost:5000**
3. Starts the frontend on **http://localhost:5173**

---

**Option 2 — Manual setup**

```bash
# 1. Install frontend dependencies
cd frontend
npm install

# 2. Install backend dependencies
cd ../backend
npm install

# 3. Start the backend (open a new terminal)
cd backend
npm start

# 4. Start the frontend (open another terminal)
cd frontend
npm run dev
```

Then open **http://localhost:5173** in your browser.

---

### 🏁 Production Build

```bash
# Build the frontend and serve everything from backend port 5000
run-prod.bat
```

Or manually:
```bash
cd frontend && npm run build
cd ../backend && npm start
```

Open **http://localhost:5000**

---

## 📡 API Endpoints

All endpoints are served from `http://localhost:5000`:

| Endpoint | Description |
|----------|-------------|
| `GET /api/news/idfc` | IDFC First Bank specific news |
| `GET /api/news/bfsi` | Banking & Financial Services news |
| `GET /api/news/markets` | Market & business news |
| `GET /api/news/commodities` | Commodities & technology news |
| `GET /api/news/world` | International news |
| `GET /api/news/india` | India government & policy news |
| `GET /api/news/sports` | Sports news |
| `GET /api/news/search?q=query` | Dynamic news search |
| `POST /api/summarize` | Article content summarizer |
| `GET /api/health` | Server health check |

---

## 🔑 Key Features

### 🏦 IDFC First Bank Branding
- Full **Maroon (#9C1D26)** color theme matching IDFC First Bank's brand identity
- Gold accent highlights for premium feel

### 📊 Live Stock Ticker
The scrolling ticker shows real-time prices for:
- **IDFC First Bank** (BSE: IDFCFIRSTB) — featured first
- BSE SENSEX & BANK NIFTY
- HDFC Bank, SBI, Kotak Bank, Reliance
- **Gold & Silver in ₹** (via NSE ETFs: GOLDBEES, SILVERBEES)
- **USD/INR** live exchange rate

### 📰 Smart News Aggregation
- **Stale-While-Revalidate caching** — instant page loads, 5-minute refresh cycle
- **Parallel image scraping** — article thumbnails fetched simultaneously
- **Strict IDFC filtering** — only shows news where "IDFC" actually appears in the content
- **Fallback images** — never shows broken image placeholders

### 🤖 AI Buy/Sell Signals
- Live TradingView technical analysis for top 9 Indian stocks
- Auto-cycles between stocks every 2 minutes

### 🌙 Dark Mode
- Full dark mode with IDFC maroon accents
- Glassmorphism navbar in dark mode

---

## 👥 Team

This project was built by a team of professionals at **IDFC First Bank**.

---

## 📝 License

This project is for internal/educational use at IDFC First Bank.

---

<div align="center">

**Built with ❤️ for IDFC First Bank**

![Maroon](https://img.shields.io/badge/Brand%20Color-%239C1D26-9C1D26?style=flat-square) 
![Bank](https://img.shields.io/badge/IDFC%20First%20Bank-2025-9C1D26?style=flat-square)

</div>
