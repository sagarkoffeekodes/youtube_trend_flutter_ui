# YouTube Trend AI — Flutter Web UI

A sleek Flutter Web dashboard that visualizes the **YouTube Trend AI** pipeline output created by your GitHub Action.

## ✨ Features
- Load daily markdown report from your GitHub repo (`trending/YYYY-MM-DD-trends.md`).
- Dashboard cards (today's summary, counts).
- Ideas & thumbnail hooks list with copy buttons.
- Script outline viewer (markdown).
- Basic analytics charts (category split, top viewed) if present in markdown.
- Date picker + region selector.
- Configurable via `assets/config.json`.

## 🚀 Setup
1. Install Flutter 3.22+ and enable web:
   ```bash
   flutter config --enable-web
   flutter --version
   ```

2. Update `assets/config.json` with your GitHub username/repo/branch:
   ```json
   {
     "github_username": "YOUR_GITHUB_USERNAME",
     "repo": "youtube_trend_ai_repo",
     "branch": "main",
     "default_region": "IN"
   }
   ```

3. Get packages & run:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```

4. Build for web:
   ```bash
   flutter build web
   ```

5. Deploy options:
   - Firebase Hosting
   - Vercel / Netlify
   - GitHub Pages (serve `build/web`).

## 🔌 How it works
- It constructs a URL like:
  `https://raw.githubusercontent.com/<username>/<repo>/<branch>/trending/2025-11-10-trends.md`
- Parses markdown sections into a `TrendReport` model.
- Displays content across **Home, Trends, Ideas, Script, Settings** pages.

## 🧩 Notes
- The parser expects headings like the ones produced by the pipeline (Today's Trend Summary, 10 Video Ideas, etc.).
- Missing sections won't crash the app; they render as empty states.
