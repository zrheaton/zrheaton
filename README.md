![Zack Heaton · Denver, Colorado · Father. Husband. Teammate.](./assets/zack.svg)

**[Explore my engineering portfolio →](https://github.com/zrheaton/zrheatonportfolio#readme)** &nbsp; · &nbsp; [Résumé (PDF)](https://github.com/zrheaton/zrheatonportfolio/blob/main/ZackHeaton_Resume_Updated_30December2026%20%281%29.pdf) &nbsp; · &nbsp; [LinkedIn](https://www.linkedin.com/in/zrheaton/)

**I’m Zack. What are you working on?**

That’s my favorite way to start a conversation, especially when the answer is *“Pull up a chair. Let me show you.”*

I’ve visited at least 27 countries and lived in five — the U.S., Germany, Mexico, the Czech Republic and Honduras. Every time I’ve had to learn my way around a new place, I’ve appreciated the people who took a few minutes to show me the ropes.

I speak, read and write both **English and Spanish** fluently. I studied the basics of German and picked up some Arabic along the way. In Honduras, I put my Spanish to work interpreting for doctors and patients. I went back to help coordinate medical teams, and in Colorado I found a place for those same skills teaching English to middle schoolers and helping their families navigate a new school system.

**So how did I end up in tech?**

Pretty much the same way I ended up bald. One day I said, *“Let’s do that.”*

I earned a cybersecurity certificate at the University of Denver in 2020 and went from running a classroom to taking Level 1 support cases at LogRhythm. As I worked my way up to Premier Services and then moved to Datadog, I kept coming back to my favorite part of teaching. Someone would show me where they were stuck, and we’d figure it out together.

That’s part of what drew me to Atlassian, where I work today. One of our values is *“Be the change you seek.”* Around my house, it’s **“Be the fix you seek.”**

When I wanted an easier way to reach my elected officials, I built PoliticalStone. When I needed to check that a folder full of files copied correctly, I wrote a script. Now I’m building Rhizophora to investigate what happens when two sources disagree about the closing price for the same minute.

If you’ve tackled one of those problems differently, it’s my turn to pull up a chair. I’d love to see how you did it.

[**Browse seven scripts**](#scripts-i-keep-around) &nbsp; · &nbsp; [**Explore PoliticalStone**](#politicalstone-llc) &nbsp; · &nbsp; [**Inside my home lab**](#in-my-home-lab)

## PoliticalStone LLC

![PoliticalStone LLC · Founder and developer · 800+ officials across 200+ pages](./assets/politicalstone.svg)

**Who represents me, and how do I actually reach them?** In 2020 I founded and ran PoliticalStone LLC to make that question easier to answer. I built a nonpartisan directory covering members of Congress and city and town councils across Colorado.

I used Wix content collections to manage records for **800+ officials** across **200+ pages**. I wrote JavaScript to decide which contact options appeared for each person. If an office published a local phone number and a website but no email address, you’d see two useful ways to get in touch.

The site has since closed. The part I’d tackle first if I built it again is keeping the directory current. A perfectly good phone number can become the wrong answer when someone new takes office.

<details>
<summary><strong>How the directory handled missing information</strong></summary>

An official could have separate phone numbers for a local office and a Washington office. I checked each field independently as the page loaded. When the local number existed, the script showed its active icon and collapsed the inactive one. The same logic handled biographies, email and social links.

That solved one problem for the visitor. The harder question for me as the owner was how to catch a record that looked complete but was out of date.

</details>

## Scripts I keep around

Seven from a larger collection of Python and PowerShell utilities I’ve written over the years. These are adapted copies with the personal paths taken out. The comparison and rename tools only report what they find.

| Python | What it does |
| --- | --- |
| [Convert HEIC photos](./scripts/convert_heic.py) | Make JPEG copies and skip files that already exist. |
| [Count words](./scripts/word_frequency.py) | Spot repeated words in a text file regardless of case. |
| [Preview a text change](./scripts/preview_replacement.py) | See exactly which lines a replacement would change. |

| PowerShell | What it does |
| --- | --- |
| [Inventory a directory](./scripts/Get-FileInventory.ps1) | List paths, sizes and timestamps across subfolders. |
| [Calculate file hashes](./scripts/Get-FolderHashes.ps1) | Generate a SHA-256 manifest for one folder. |
| [Compare two folders](./scripts/Compare-FolderCopies.ps1) | Find missing or changed copies by relative path and file content. |
| [Plan a batch rename](./scripts/Get-DateRenamePlan.ps1) | Preview names based on modification time and avoid collisions. |

## In my home lab

**Servers and networking.** I run Docker services, manage remote access and monitor my firewall. If something works through a browser but fails as a background job, [here’s what I’d look for in Windows logs](https://github.com/zrheaton/zrheatonportfolio#following-a-security-event).

**Rhizophora.** I day-trade crypto and write tools to automate parts of my research. When two sources disagree on a closing price for the same minute, I set the conflict aside for review. I want to be able to rerun a test and explain exactly why the result changed.

Working on a home lab, a civic tech project or a better way to do one of these jobs? [I’d love to compare notes.](https://www.linkedin.com/in/zrheaton/)
