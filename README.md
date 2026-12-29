# DeveloperPortfolio

I’m Saksham Bhardwaj, a first-semester B.Tech CSE student at K.R. Mangalam University. This CSE103 portfolio shows how I inspected my Ubuntu workstation, automated a backup and compared two REST responses.

[GitHub](https://github.com/sakshamenv) · [LinkedIn](https://www.linkedin.com/in/saksham-bhardwaj-9a0929425) · [Portfolio site](https://sakshamenv.github.io/DeveloperPortfolio/)

| Lab | Work | Screenshots |
| --- | --- | --- |
| 01 · Linux | [System and binary conversions](Linux/system_profile.md) · [Command outputs](Linux/commands_output.txt) | [Hardware](Screenshots/hardware.png) · [Commands](Screenshots/commands.png) |
| 02 · Bash | [System report](ShellScripts/sysinfo.sh) · [Saved report](ShellScripts/sysinfo_output.txt) · [Backup](ShellScripts/backup.sh) | [Report](Screenshots/sysinfo.png) · [Backup and restore](Screenshots/backup_demo.png) |
| 03 · Git and REST | [API notes](API/api_summary.md) · [Profile](API/github_profile.json) · [Posts](API/sample_posts.json) · [Python analysis](API/analyse.py) | [Requests](Screenshots/requests.png) · [Python](Screenshots/python.png) |
| 04 · Career | [Résumé](Portfolio/resume.pdf) · [Roadmap](Portfolio/learning_roadmap.md) · [Website](index.html) | [Evidence folder](Screenshots/) |

## Run the lab on Ubuntu

Use Bash with Git, Python 3, curl and jq installed. From the repository root:

```bash
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh "$PWD"
tail -1 ~/DeveloperPortfolio_Backups/backup.log
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/analyse.py
git log --oneline
```

The backup script writes a timestamped tar.gz archive outside the project. It rejects missing folders and records failures in the same log as successful runs. The JSON files are snapshots, so the Python analysis also works offline.

## More evidence

- [Repository creation and clone](Screenshots/setup.png) · [Public repository](Screenshots/repository.png) · [Commits and Pages configuration](Screenshots/history.png)
- [Binary arithmetic](Screenshots/binary.png) · [Semester roadmap](Screenshots/roadmap.png)
- [GitHub profile](Screenshots/github_profile.png) · [LinkedIn profile](Screenshots/linkedin_profile.png) · [LinkedIn project](Screenshots/linkedin_project.png) · [Live website](Screenshots/website.png)
