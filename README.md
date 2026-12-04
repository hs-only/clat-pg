# CLAT PG 2027 – Official Pattern CBT Mock Portal & PYQ Suite

A 100% static, zero-backend web application replicating the **Consortium of NLUs / TCS iON Computer-Based Test (CBT)** exam interface, complete with a **4-Phase Strategic Study Plan**, **PYQ Papers**, **Recent 5/7/9-Judge Constitution Bench Sectional Tests**, **120-Question Full-Length Mock Simulator**, and **Downloadable Score & Explanation Reports (PDF / HTML / CSV)**.

---

## Key Features

1. **Authentic TCS iON / Consortium CBT Interface**:
   - Official Pre-Test Instructions screen with the 5-state palette legend and mandatory candidate declaration checkbox.
   - Split-screen workspace: independently scrollable **Comprehension Passage** on the left (`A-`, `A`, `A+` font-size controls, redacted citation during exam) and **Question + 4 Radio Options** on the right.
   - Live countdown timer (`HH:MM:SS`), Passage Jumper dropdown, `Question Paper` full-view modal, and `Instructions` modal.
   - Exact 5-State TCS iON Question Palette with live counters:
     - **Answered** (Green shield)
     - **Not Answered** (Red inverted shield)
     - **Not Visited** (Gray box)
     - **Marked for Review** (Purple circle)
     - **Answered & Marked for Review** (Purple circle with green check — *considered for evaluation*, matching the real exam).
   - Auto-saves in-progress sessions to `localStorage` every few seconds so accidental page refreshes never lose progress.

2. **Post-Test Review & Downloadable Reports**:
   - Instant evaluation with `+1.00` for correct, `-0.25` for incorrect, and `0.00` for unattempted.
   - Subject-wise accuracy and net score breakdown table.
   - Unlocks the **Full Supreme Court Case Name, Citation, Bench Strength, and Detailed Legal Explanation** for every question.
   - **Practice mode during the test**: the `👁 Show Case Name` button in the exam screen shows the case name and citation under each question. It is off at the start of every test (some questions ask you to identify the redacted case), and attempts where it was used are tagged "Practice mode" in the results and history.
   - **3 Report Download Formats**:
     - **Print / Save as PDF** (`🖨 PDF Report`)
     - **Standalone Offline HTML Report** (`⬇ HTML` — contains every passage, question, all 4 options, candidate's answer, correct answer, and full explanation)
     - **Excel / Google Sheets CSV Report** (`📊 CSV`)

3. **Built-In Question Bank**:
   - ★ **CLAT PG 2027 Special Mock: 2026 Judgments & Bills (120 Questions / 24 Passages, 120 Mins)** — follows the official CLAT 2027 PG pattern (24 passages × 5 Qs) and covers only 2026 developments: the Constitution (131st/132nd Amendment) Bills, the Keralam, Supreme Court Judges, Tribunals Reforms, Public Examinations, National Honour and MMDR Amendment Acts 2026, plus the year's key Supreme Court rulings (Jai Bir Singh 9-J, Arjun Flour Mills 7-J, Bihar SIR, Art. 22 re-arrest, s.69 BNS, BNSS s.35, Vanashakti III, Tiger Global, and more).
   - **Full-Length Mock Test 1 (120 Questions / 20 Passages, 120 Mins)**
   - **CLAT PG 2024 – Official Pattern & Landmark Passages (PYQ) (30 Questions / 5 Passages)**
   - **CLAT PG 2022–2023 – High-Yield Landmark Passages (PYQ) (30 Questions / 5 Passages)**
   - **Sectional Test 1: Recent 5, 7 & 9-Judge Constitution Bench Rulings (2023–2025) (30 Questions / 5 Passages)**
   - **Sectional Test 2: Jurisprudence & Legal Theory Masterclass (24 Questions / 4 Passages)**
   - **Sectional Test 3: Criminal (IPC/BNS, CrPC/BNSS, IEA/BSA), Family, Arbitration, International & IPR/IBC (30 Questions / 5 Passages)**
   - **Repeat labels**: the bank has 78 unique passages (444 unique questions). Several PYQ papers and sectional tests re-use passages from the full mocks; each dashboard card says how many of its passages repeat and from which test. Full Mock 4 (all 20 passages repeated from Mocks 1–3) is hidden from the dashboard but kept so earlier results and paused sessions still open.

---

## Free Hosting Guide (GitHub Pages or Cloudflare Pages)

Because this app has **zero build steps and zero external dependencies**, it deploys directly out of the box:

### Option A: GitHub Pages (100% Free)
> **Before every deploy**, run `./tools/bump-asset-version.sh`. It refreshes the `?v=` stamp on every CSS/JS file in `index.html`, so students' browsers never mix cached old files with new ones (GitHub Pages caches each file for 10 minutes).

1. Push this folder to a GitHub repository:
   ```bash
   git init
   git add .
   git commit -m "Initial CLAT PG Mock Portal"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<repo-name>.git
   git push -u origin main
   ```
2. On GitHub, go to **Settings → Pages**.
3. Under **Build and deployment**, select **Deploy from a branch** → Branch: `main` / `/ (root)` → Click **Save**.
4. Your live link will be ready at `https://<your-username>.github.io/<repo-name>/` in ~60 seconds!

### Option B: Cloudflare Pages (100% Free)
1. Go to the Cloudflare Dashboard → **Workers & Pages** → **Create** → **Pages** → **Connect to Git** (or **Upload assets** directly).
2. Leave **Build command** blank and set **Build output directory** to `/`.
3. Click **Save and Deploy**.
