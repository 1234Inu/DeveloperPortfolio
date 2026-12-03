# DeveloperPortfolio — Beginner Developer Ecosystem Capstone

**Student:** Inesh Tandon | **Roll No:** `2601660052`  
**Programme:** BCA (Cybersecurity) — School of Engineering & Technology (SOET), K.R. Mangalam University, Gurugram  
**Batch:** 2026–2029 | **Course:** CSE103  

- **GitHub Profile:** [github.com/1234Inu](https://github.com/1234Inu)
- **LinkedIn Profile:** [linkedin.com/in/inesh-tandon-8a4091430](https://www.linkedin.com/in/inesh-tandon-8a4091430/)
- **Live Portfolio Website:** [1234inu.github.io/DeveloperPortfolio](https://1234Inu.github.io/DeveloperPortfolio)

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/                  # Q1 — CO1 | System profile and Linux command outputs
│   ├── system_profile.md
│   └── commands_output.txt
├── ShellScripts/           # Q2 — CO2 | Bash automation scripts & sample output
│   ├── sysinfo.sh
│   ├── sysinfo_output.txt
│   └── backup.sh
├── API/                    # Q3 — CO3 | REST API responses, Python script & summary
│   ├── fetch_api.py
│   ├── github_profile.json
│   ├── sample_posts.json
│   └── api_summary.md
├── Portfolio/              # Q4 — CO4 | Resume PDF and personalised learning roadmap
│   ├── resume.pdf
│   └── learning_roadmap.md
├── Screenshots/            # Supporting screenshots for all sections
│   ├── backup_demo.png
│   ├── github_profile.png
│   └── linkedin_profile.png
├── .gitignore
├── index.html              # GitHub Pages portfolio website
└── README.md
```

---

## Capstone Sections

### Q1 — Linux Commands & System Documentation (`Linux/`)
- Hardware and OS profile of my workstation (Dell Latitude 3420 / Kali Linux 2026.2 VM) in [`Linux/system_profile.md`](./Linux/system_profile.md).
- Step-by-step manual binary conversions (`75₁₀ → 1001011₂` and `110101₂ → 53₁₀`).
- Captured outputs from `ls -la ~`, `ps aux | head -10`, `df -h`, and `free -h` in [`Linux/commands_output.txt`](./Linux/commands_output.txt).

### Q2 — Shell Scripting & Automation (`ShellScripts/`)
- [`ShellScripts/sysinfo.sh`](./ShellScripts/sysinfo.sh): Prints a formatted system report (student header, date, CPU model/cores, memory usage via `free -h` + `awk`, and top 3 CPU processes). Output saved to [`ShellScripts/sysinfo_output.txt`](./ShellScripts/sysinfo_output.txt).
- [`ShellScripts/backup.sh`](./ShellScripts/backup.sh): Validates directory arguments, creates timestamped `.tar.gz` archives in `~/DeveloperPortfolio_Backups/`, displays archive size, and logs each run to `backup.log`.

### Q3 — GitHub Repository & API Interaction (`API/`)
- Public repository maintained with Conventional Commits (`feat:`, `docs:`, `data:`, `chore:`) and a Python/OS `.gitignore`.
- REST API data fetched via `curl`, `jq`, and [`API/fetch_api.py`](./API/fetch_api.py) from the GitHub Users API and JSONPlaceholder, documented in [`API/api_summary.md`](./API/api_summary.md).

### Q4 — Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html`)
- One-page ATS-friendly technical resume: [`Portfolio/resume.pdf`](./Portfolio/resume.pdf).
- Personalised semester-wise learning roadmap (Track C — Cybersecurity): [`Portfolio/learning_roadmap.md`](./Portfolio/learning_roadmap.md).
- Responsive GitHub Pages portfolio website: [`index.html`](./index.html).

---

## Supporting Screenshots (`Screenshots/`)

- **Backup Script Demo:** [`Screenshots/backup_demo.png`](./Screenshots/backup_demo.png)
- **GitHub Profile:** [`Screenshots/github_profile.png`](./Screenshots/github_profile.png)
- **LinkedIn Profile:** [`Screenshots/linkedin_profile.png`](./Screenshots/linkedin_profile.png)
