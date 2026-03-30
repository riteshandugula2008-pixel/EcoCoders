# PriceCompare — Fixed & Upgraded

## Fixes Applied

### 1. Price Accuracy (Root Cause Fixed)
**Problem:** Prices shown didn't match the store when you opened the link.
**Root cause:** Server was sending `item.link` (a Google Shopping redirect URL) instead of `item.product_link` (the actual store product page URL).
**Fix:** `server.js` now sends `product_link` as the direct URL. Each "View on Store" button now opens the **exact product page** where the displayed price applies.

### 2. Image Upload (Fully Working)
**Problem:** Upload tab would identify the product but not search for prices.
**Fix:** 
- New `/api/image-search` endpoint: Gemini AI identifies the product → immediately runs SerpAPI Google Shopping search → returns full price comparison results
- Both **Upload Photo** and **AI Lens** tabs now trigger a complete price comparison automatically after identification
- Barcode detection still works as the first attempt before AI

### 3. Google Lens Tab (Real Price Comparison)
**Problem:** Lens tab just showed "paste from Google Lens" instructions.
**Fix:** Upload any photo → Gemini AI identifies the exact product → real-time prices from all stores appear in the results

### 4. Agentic Browser Mode (NEW)
**How to use:** Toggle "🤖 Agentic Mode" at the top
- Describe what you need in natural language
- The agent automatically:
  1. Parses your intent with Gemini
  2. Runs multiple search queries in parallel
  3. Deduplicates and ranks by value (price + rating)
  4. Generates a personalized buying recommendation
  5. Streams progress step-by-step via SSE

## Setup
1. Copy `.env.example` to `.env` and add your API keys
2. `npm install`
3. `npm start` or run `START.bat` (Windows) / `./start.sh` (Mac/Linux)
4. Open http://localhost:3000

## API Keys Required
- **SERPAPI_KEY** — from serpapi.com (already in .env)
- **GEMINI_API_KEY** — from aistudio.google.com (free, optional but recommended)
