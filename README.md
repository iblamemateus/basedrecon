<div align="center">
<<<<<<< HEAD
  <img src="basedrecon_logo.png" alt="BasedRecon logo" width="420">
  <h3>Modular OSINT Toolkit, Attack Surface Mapping &amp; Digital Forensics Suite</h3>
  <p>
    <img src="https://img.shields.io/badge/Ruby-3.x-CC342D?style=flat-square&amp;logo=ruby&amp;logoColor=white" alt="Ruby 3.x">
    <img src="https://img.shields.io/badge/Version-1.0.2-00C853?style=flat-square" alt="Version 1.0.2">
    <img src="https://img.shields.io/badge/Modules-16%20OSINT%20%2F%20Forensics-1F2937?style=flat-square" alt="16 OSINT and forensics modules">
    <img src="https://img.shields.io/badge/Interface-Visual%20HUD%20%2B%20BSRConsole-00C853?style=flat-square" alt="Visual HUD and BSRConsole">
=======
  <img src="basedrecon_logo.png" alt="BasedRecon Logo" width="420" />

  <h3>Modular OSINT Toolkit & Attack Surface Mapping</h3>

  <p>
    <img src="https://img.shields.io/badge/Ruby-3.x-CC342D?style=flat-square&logo=ruby&logoColor=white" alt="Ruby" />
    <img src="https://img.shields.io/badge/Version-1.0.2-00C853?style=flat-square" alt="Version" />
    <img src="https://img.shields.io/badge/Modules-16%20OSINT%20%2F%20Recon-1F2937?style=flat-square" alt="Modules" />
    <img src="https://img.shields.io/badge/Interface-Visual%20HUD%20%2B%20BSRConsole-00C853?style=flat-square" alt="Interface" />
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9
  </p>
  <p>
    <a href="README.md">🇺🇸 English</a> |
    <a href="README.pt-BR.md">🇧🇷 Português (BR)</a>
  </p>
</div>

---

## Overview

<<<<<<< HEAD
**BasedRecon** is a Ruby-based OSINT and digital forensics toolkit for analysts and security researchers. Its **16 modules** cover identity, business records, network infrastructure, web inspection, and local file metadata.
=======
**BasedRecon** is a Ruby-based OSINT toolkit for attack surface mapping, built for Red Teamers, threat analysts, and security researchers. Designed around a lightweight CLI architecture, it combines **16 specialized modules** across individual intelligence, corporate reconnaissance, network/infrastructure discovery, web inspection, and local file metadata analysis.
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9

Use the **Visual HUD** for a menu-driven interface or open **BSRConsole** for an interactive command-line interface.

<!-- Main HUD: set the filename to the new capture with display aliases and no local IP, then uncomment this block.
<p align="center">
  <img src="images/MAIN-HUD-FILENAME.png" alt="BasedRecon Visual HUD showing the main menu" width="880">
</p>
-->

## Live HTML Reports

<<<<<<< HEAD
**Massive Complete Recon** can display results in an interactive HTML report with PDF export. The report server runs locally at `127.0.0.1:4444`.
=======
The Massive Complete Recon module orchestrates multiple reconnaissance operations and generates a local, interactive HTML report (`127.0.0.1:4444`) with PDF export via the browser's print dialog.
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9

<!-- Uncomment after replacing the current report screenshot with a fictional or sanitized demo.
<p align="center">
  <img src="images/report.png" alt="BasedRecon local HTML report showing demo data" width="880">
</p>
-->

## Module Showcase
<<<<<<< HEAD

The Visual HUD groups modules by category, so you can go straight to the tools you need.

<!-- Put only the replacement screenshots, without third-party data or sensitive information, in images/readme/ and commit them with both READMEs. -->
=======
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9
<table align="center">
  <tr>
    <td align="center" width="50%"><img src="images/example01.png" alt="BasedRecon gallery screenshot 1" width="440"></td>
    <td align="center" width="50%"><img src="images/example02.png" alt="BasedRecon gallery screenshot 2" width="440"></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="images/example03.png" alt="BasedRecon gallery screenshot 3" width="440"></td>
    <td align="center" width="50%"><img src="images/example04.png" alt="BasedRecon gallery screenshot 4" width="440"></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="images/example05.png" alt="BasedRecon gallery screenshot 5" width="440"></td>
    <td align="center" width="50%"><img src="images/example06.png" alt="BasedRecon gallery screenshot 6" width="440"></td>
  </tr>
  <tr>
<<<<<<< HEAD
    <td align="center" width="50%"><img src="images/example07.png" alt="BasedRecon gallery screenshot 7" width="440"></td>
    <td align="center" width="50%"><img src="images/example08.png" alt="BasedRecon Network and Infrastructure menu" width="440"></td>
=======
    <td align="center" width="50%">
      <img src="images/example07.png" alt="Recon Module" width="100%">
    </td>
    <td align="center" width="50%">
      <img src="images/example08.png" alt="Recon Module" width="100%">
    </td>
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9
  </tr>
</table>
---

## Installation & Dependencies

### Core Requirements

- **Ruby** 3.0 or later and **Bundler** (`gem install bundler`)
- **Linux**, **macOS**, or **Windows**
- An internet connection for setup and features that use online sources

### Setup

```bash
git clone https://github.com/iblamemateus/basedrecon.git
cd basedrecon
ruby install.rb
```

### External Dependencies

<<<<<<< HEAD
| Dependency | Purpose |
| :--- | :--- |
| `exiftool` | Reads metadata from supported local files in **File Metadata**. |
| `nmap` | Optional network inspection integration. |
| `holehe` | Optional email footprint integration. A result alone does not verify account ownership or activity. |
=======
BasedRecon runs out of the box for most passive OSINT checks, but installing the tools below unlocks metadata extraction and active reconnaissance capabilities:

| Dependency | Purpose |
| :--- | :--- |
| **`exiftool`** | Required by the **File Metadata** module (`forensics/metadata`) to extract EXIF, author, device, and GPS data |
| **`nmap`** | Enables optional active port & service scanning hooks inside **Shodan Host Recon** (`network/shodan`) |
| **`holehe`** | Checks whether an email address is registered on more than 120 websites and online services, without sending notifications to the target email address (`individual/email`) |
| **Notice** | The `install.rb` installation file installs the dependencies by default. However, in the event of any discrepancies, manual installation is required (not mandatory, but recommended). |
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9

If ExifTool isn't available after setup, install it with your package manager. The package is `libimage-exiftool-perl` on Debian and Ubuntu, `perl-image-exiftool` on Arch, `exiftool` with Homebrew, and `OliverBetz.ExifTool` with WinGet.

---

## Modules

### 1. Individual & Identity OSINT

| Module | Description |
| :--- | :--- |
<<<<<<< HEAD
| **Username Recon** | Checks public platforms for matching usernames. A match does not establish that two profiles belong to the same person. |
| **Email Footprint** | Summarizes signals from public sources and breach notifications. Findings may be incomplete or incorrect. |
| **Phone Lookup** | Summarizes publicly available number, carrier, and region information. |
| **GitHub Leaker** | Reviews author metadata in public GitHub activity. |
=======
| **Username Recon** | Searches across 70+ major social networks and online platforms to identify profiles associated with a username. On a hit, offers interactive `y/N` pivoting into **GitHub Leaker** and **Email Footprint** to keep digging from the same identity. |
| **Email Footprint** | Maps the domain's mail servers via MX records, checks registered accounts on 120+ sites with `holehe`, surfaces public GitHub commits associated with the address, and checks known data breaches via XposedOrNot, including password-exposure risk levels per breach. |
| **Phone Lookup** | Extracts carrier and regional information, evaluates VoIP/burner indicators, checks public spam databases, and generates targeted Google Dorks. |
| **GitHub Leaker** | Analyzes public GitHub push events to extract commit author identities and email addresses from commit metadata, with `y/N` pivoting into **Email Footprint** when an address surfaces. |
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9

### 2. Corporate & Brand Intelligence

| Module | Description |
| :--- | :--- |
| **CNPJ Corporate (BR)** | Looks up Brazilian business registration and company status. |
| **Corporate Identity** | Summarizes domain registration and email authentication records. |
| **Admin Panel Search** | Reviews web administration exposure during an authorized assessment. |
| **ORG Dorks Generator** | Helps organize search queries for a review of an organization's public information. |
| **CMS & WAF Technology Inspector** | Summarizes visible web technologies and security headers. |
| **Massive Complete Recon** | Brings assessment results together in a local HTML report. |

### 3. Network & Infrastructure Reconnaissance

| Module | Description |
| :--- | :--- |
| **Domain & Subdomains** | Summarizes DNS records and related hostnames for inventory review. |
| **Shodan Host Recon** | Summarizes public infrastructure and service information. |
| **IP Geolocation & ASN** | Looks up approximate IP geolocation and network ownership information. |
| **BSSID / MAC Inspector** | Uses hardware address prefixes to identify manufacturers and summarize address properties. |
| **Fast Web Vuln Scanner** | Flags potential web security issues for review. Results require independent validation. |

### 4. File Metadata Analysis

<<<<<<< HEAD
=======
Local file analysis for extracting information that may not be immediately visible to the user, powered by ExifTool.

>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9
| Module | Description |
| :--- | :--- |
| **File Metadata** | Reads embedded metadata from local files, such as image dimensions, software, device information, or GPS fields when present. |

### 5. Utilities & Configuration

| Utility | Description |
| :--- | :--- |
| **API Key Manager** | Manages optional credentials for supported integrations. |

---

## Module Documentation

See [`docs/`](docs/README.md) for module notes, supported inputs, and configuration details.

## Usage

### Visual HUD Mode (Default)

```bash
ruby bin/basedrecon
```

| Flag | Description |
| :--- | :--- |
| *(none)* | Opens the Visual HUD. |
| `-c`, `--console` | Opens BSRConsole. |
| `-h`, `--help` | Shows usage help. |
| `-v`, `--version` | Prints the current version. |

### Example: Inspect a Local Image

1. Create a blank image or use a photo you own, then save a copy as `demo.png` in the project folder.
2. Open the Visual HUD and choose **Metadata & File Forensics**, then **File Metadata**.
3. Enter `./demo.png`. Check which fields are present. A clean demo image may show its format and dimensions but have no GPS data.

A file can contain dates, device names, or GPS coordinates that aren't visible in the image. Review the output before sharing it.

---

## Interactive Console (`BSRConsole`)

**BSRConsole** is a lightweight shell for browsing the toolkit from your terminal. Its shared output formatter adds context to results and distinguishes warnings and errors.

<!-- Use only the replacement console screenshots in images/readme/. Do not reuse the old captures. -->
<p align="center">
  <img src="images/console01.png" alt="BSRConsole screenshot 1" width="880">
</p>

<p align="center">
  <img src="images/console02.png" alt="BSRConsole screenshot 2" width="880">
</p>

<p align="center">
  <img src="images/console03.png" alt="BasedRecon interactive console showing an Email Footprint example" width="880">
</p>

### Launch

```bash
ruby bin/basedrecon --console
```

### Console Navigation

| Command | Description |
| :--- | :--- |
<<<<<<< HEAD
| `modules` | Lists the available modules. |
| `options` | Shows the selected module's inputs. |
| `menu` | Returns to the Visual HUD. |
| `back` | Returns from the selected module. |
| `clear` | Clears the terminal screen. |
| `exit` / `quit` | Exits BasedRecon. |
=======
| `modules` | Lists all 16 OSINT & recon modules with index numbers |
| `use <path \| #>` | Loads a module by path (e.g., `individual/github`) or index (e.g., `use 4`) |
| `set TARGET <value>` | Sets the target value (kept across module switches) |
| `options` | Displays the loaded module, current `TARGET`, and expected input format |
| `run` / `exploit` | Executes the active module |
| `run menu` / `menu` | Opens the Visual HUD Menu |
| `back` | Unloads the active module |
| `clear` | Clears the terminal screen |
| `exit` / `quit` | Exits BasedRecon |
>>>>>>> bc830da4f2d2bb5a89ca9ebbd654a3f193fc5fa9

---

## Legal Disclaimer

BasedRecon is intended for **education, authorized security assessments, and defensive research**. Work only with files and systems you own or have permission to assess. Check results before drawing conclusions and remove personal information before sharing screenshots or reports. You are responsible for how you use the tool and for following applicable laws.

## Author

<div align="center">
  <p>
    <code>Author: <b><a href="https://github.com/iblamemateus">Matheus Vasconcelos</a></b> (@iblamemateus)</code><br>
    <code>IG: <b><a href="https://www.instagram.com/teusmann/">@teusmann</a></b></code>
  </p>
  <sub>Beyond the Surface. Into the Intelligence.</sub>
</div>
