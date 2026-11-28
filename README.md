# DeveloperPortfolio — Archit Shukla

> **CSE103 Beginner Developer Ecosystem Portfolio**  
> **Student:** Archit Shukla (`2601010043`) | **Programme:** B.Tech CSE (Batch 2026–2030)  
> **University:** K.R. Mangalam University, Gurugram  
> **Live Portfolio (GitHub Pages):** https://surfingtheinanimatesenses.github.io/DeveloperPortfolio  
> **GitHub:** https://github.com/surfingtheinanimatesenses | **LinkedIn:** https://www.linkedin.com/in/vedicvigilante  
> **Coding Profiles:** [Codeforces (`archiearchuarchitt`)](https://codeforces.com/profile/archiearchuarchitt) | [LeetCode (`surfingtheinanimatesenses`)](https://leetcode.com/u/surfingtheinanimatesenses/) | [HackerRank (`zdarkxks`)](https://www.hackerrank.com/profile/zdarkxks)

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/          # Q1 (CO1) — Workstation system profile, binary math, and command outputs
├── ShellScripts/   # Q2 (CO2) — Executable Bash scripts (sysinfo.sh, backup.sh) and output
├── API/            # Q3 (CO3) — GitHub & JSONPlaceholder API responses and REST summary
├── Portfolio/      # Q4 (CO4) — One-page technical resume PDF and learning roadmap
├── Screenshots/    # Supporting terminal, GitHub profile, and LinkedIn screenshots
├── .gitignore      # Excludes Python cache, .env, and OS artifacts
├── index.html      # GitHub Pages portfolio homepage
└── README.md       # Project overview
```

---

## Portfolio Sections

### 1. Linux Commands & System Documentation (`Linux/`) — CO1
- [`Linux/system_profile.md`](Linux/system_profile.md) — Hardware & OS summary collected via `lscpu`, `free -h`, `lsblk`, and `uname -a`, along with step-by-step decimal-to-binary (`75₁₀ → 1001011₂`) and binary-to-decimal (`110101₂ → 53₁₀`) conversions.
- [`Linux/commands_output.txt`](Linux/commands_output.txt) — Captured terminal outputs of `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h`.

### 2. Shell Scripting & Automation (`ShellScripts/`) — CO2
- [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh) — Executable Bash script printing student metadata, timestamp, CPU model/cores, memory usage via `free -h` + `awk`, top 3 CPU-consuming processes via `ps | sort | head`, and a completion footer. Output saved in [`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt).
- [`ShellScripts/backup.sh`](ShellScripts/backup.sh) — Executable Bash archive utility validating arguments and directory existence, generating timestamped `.tar.gz` backups inside `~/DeveloperPortfolio_Backups/`, reporting archive size, and appending status entries to `backup.log`.

### 3. GitHub Workflow & REST API Interaction (`API/`) — CO3
- [`API/github_profile.json`](API/github_profile.json) — Live response fetched from `https://api.github.com/users/surfingtheinanimatesenses` using `curl`.
- [`API/sample_posts.json`](API/sample_posts.json) — 100 public post objects fetched from `https://jsonplaceholder.typicode.com/posts` and verified with `jq length`.
- [`API/api_summary.md`](API/api_summary.md) — Concise explanation of REST APIs, `200 OK` vs `404 Not Found` HTTP status codes, and a breakdown of the `jq` projection filter.

### 4. Developer Portfolio & Career Roadmap (`Portfolio/` & Root) — CO4
- [`Portfolio/resume.pdf`](Portfolio/resume.pdf) — One-page technical resume featuring education, skills, `DeveloperPortfolio` & project links, and contact handles.
- [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md) — Semester-wise roadmap covering Semester 1 foundations, Semester 2 core CS (DSA, Databases, Web basics + target certification), and Semester 3+ specialisation in Full-Stack Systems.
- [`index.html`](index.html) — Responsive portfolio website deployed via GitHub Pages.

---

## Screenshots (`Screenshots/`)

### Backup Script Execution (`backup.sh`)
![Backup Script Demo](Screenshots/backup_demo.png)

### GitHub Profile
![GitHub Profile Screenshot](Screenshots/github_profile.png)

### LinkedIn Profile
![LinkedIn Profile Screenshot](Screenshots/linkedin_profile.png)

---

<sub><em>"sad and happy at the same time tho because i did not write a single line of code💔"</em></sub>
