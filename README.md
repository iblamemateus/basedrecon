<div align="center">
  <img src="basedrecon_logo.png" alt="BasedRecon logo" width="420">
  <h3>Modular OSINT Toolkit, Attack Surface Mapping &amp; Digital Forensics Suite</h3>
  <p>
    <img src="https://img.shields.io/badge/Ruby-3.x-CC342D?style=flat-square&amp;logo=ruby&amp;logoColor=white" alt="Ruby 3.x">
    <img src="https://img.shields.io/badge/Version-1.0.2-00C853?style=flat-square" alt="Version 1.0.2">
    <img src="https://img.shields.io/badge/Modules-16%20OSINT%20%2F%20Forensics-1F2937?style=flat-square" alt="16 OSINT and forensics modules">
    <img src="https://img.shields.io/badge/Interface-Visual%20HUD%20%2B%20BSRConsole-00C853?style=flat-square" alt="Visual HUD and BSRConsole">
  </p>
  <p>
    <a href="README.md">🇺🇸 English</a> |
    <a href="README.pt-BR.md">🇧🇷 Português (BR)</a>
  </p>
</div>

---

## Overview

**BasedRecon** is a Ruby-based OSINT and digital forensics toolkit for analysts and security researchers. Its **16 modules** cover identity, business records, network infrastructure, web inspection, and local file metadata.

Use the **Visual HUD** for a menu-driven interface or open **BSRConsole** for an interactive command-line interface.

<p align="center">
  <a href="images/example01.png"><img src="images/example01.png" alt="BasedRecon Visual HUD showing the main menu" width="880"></a>
</p>

[Quick Module Guide](#quick-module-guide)

## Installation & Dependencies

### Core Requirements

- **Ruby** 3.0 or later and **Bundler** (`gem install bundler`)
- **Linux**, **macOS**, or **Windows**
- An internet connection for setup and features that use online sources

### Setup

```bash
git clone https://github.com/iblamemateus/basedrecon.git
cd basedrecon
ruby install.rb (for automatic install)
```

The installer can install system dependencies.

### External Dependencies

| Dependency | Purpose |
| :--- | :--- |
| `exiftool` | Reads metadata from supported local files in **File Metadata**. |
| `nmap` | Optional network inspection integration. |
| `holehe` | Optional email footprint integration. A result alone does not verify account ownership or activity. |

If ExifTool isn't available after setup, install it with your package manager. The package is `libimage-exiftool-perl` on Debian and Ubuntu, `perl-image-exiftool` on Arch, `exiftool` with Homebrew, and `OliverBetz.ExifTool` with WinGet.

## Quick Module Guide

The [`docs/` index](docs/README.md) lists some guides for a few available models

- [Username Recon](docs/individual-username.md)
- [IP Geolocation & ASN](docs/network-ip.md)
- [Shodan Host](docs/network-shodan.md)
- [CNPJ Corporate (BR)](docs/corporate-cnpj.md)
- [Corporate Identity](docs/corporate-identity.md)

## Module Showcase

The Visual HUD groups modules by category, so you can go straight to the tools you need.

<table align="center">
  <tr>
    <td align="center" width="50%"><a href="images/example01.png"><img src="images/example01.png" alt="BasedRecon gallery screenshot 1" width="440"></a></td>
    <td align="center" width="50%"><a href="images/example02.png"><img src="images/example02.png" alt="BasedRecon gallery screenshot 2" width="440"></a></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="images/example03.png"><img src="images/example03.png" alt="BasedRecon gallery screenshot 3" width="440"></a></td>
    <td align="center" width="50%"><a href="images/example04.png"><img src="images/example04.png" alt="BasedRecon gallery screenshot 4" width="440"></a></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="images/example05.png"><img src="images/example05.png" alt="BasedRecon gallery screenshot 5" width="440"></a></td>
    <td align="center" width="50%"><a href="images/example06.png"><img src="images/example06.png" alt="BasedRecon gallery screenshot 6" width="440"></a></td>
  </tr>
  <tr>
    <td align="center" width="50%"><a href="images/example07.png"><img src="images/example07.png" alt="BasedRecon gallery screenshot 7" width="440"></a></td>
    <td align="center" width="50%"><a href="images/example08.png"><img src="images/example08.png" alt="BasedRecon Network and Infrastructure menu" width="440"></a></td>
  </tr>
</table>

---

## Interactive Console (`BSRConsole`)

**BSRConsole** is a lightweight shell for browsing the toolkit from your terminal. Its shared output formatter adds context to results and distinguishes warnings and errors.

### Launch

```bash
ruby bin/basedrecon --console
```

<table align="center">
  <tr>
    <td align="center" width="33%"><a href="images/console01.png"><img src="images/console01.png" alt="BSRConsole 01" width="280"></a></td>
    <td align="center" width="33%"><a href="images/console02.png"><img src="images/console02.png" alt="BSRConsole 02" width="280"></a></td>
    <td align="center" width="33%"><a href="images/console03.png"><img src="images/console03.png" alt="BSRConsole 03" width="280"></a></td>
  </tr>
</table>

### Console Navigation

| Command | Description |
| :--- | :--- |
| `modules` | Lists the available modules. |
| `options` | Shows the selected module's inputs. |
| `menu` | Returns to the Visual HUD. |
| `back` | Returns from the selected module. |
| `clear` | Clears the terminal screen. |
| `exit` / `quit` | Exits BasedRecon. |

### Module List Excerpt

The `modules` command shows the catalog. The excerpt below does not run a module.

```text
basedrecon > modules

AVAILABLE MODULES AND DESCRIPTION
1    individual/username    Searches for a username across 70+ main social networks
2    individual/email       Checks MX records, holehe account hits, GitHub commits, and data breaches
3    individual/phone       Extracts carrier, burner risk, spam DBs, and deep dorks
4    individual/github      Extracts real author names and hidden emails from push events
5    corporate/cnpj         Retrieves partners (QSA), share capital, and federal status
6    corporate/identity     Maps official RDAP owner and DMARC policy
7    corporate/adminpanel   Search for admin pages using two wordlists (quick and complete)
8    corporate/dork         Interactive TTY selector for organization search dorks (docs, configs, logins, subdomains)
9    corporate/massive      [AUTO] Full OSINT pipeline + Live Local HTML Report Server
10   network/domain         Maps DNS records (A, MX, NS, SPF/TXT) and subdomains
11   network/shodan         Enumerates open ports, services, CPEs, and Nmap Active Scan
12   network/web            [ACTIVE] CMS & WAF/CDN detection, and OWASP headers
13   network/ip             Extracts physical coordinates, ISP, and BGP ASN details
14   network/bssid          Identifies hardware vendor (OUI) and MAC address properties from a BSSID
15   network/vuln           [ACTIVE] Fast CVE Lookup, CORS & Critical Files exposure
16   forensics/metadata     Extracts hidden EXIF, author, and GPS data from files

basedrecon > use 2
[*] Loaded module: individual/email
basedrecon (individual/email) > set target example@example.com
TARGET => example@example.com
basedrecon (individual/email) > run

[*] Starting Email Footprint for: example@example.com...

 - [1/4] DOMAIN & MAIL SERVERS (MX)
[+] Mail Server :  (Priority: 0)

 - [2/4] REGISTERED ACCOUNTS (HOLEHE)
[*] Probing public endpoints via holehe...
[+] Registered  : any.do
[+] Registered  : flickr.com
[+] Registered  : freelancer.com
[+] Registered  : lastpass.com
[+] Registered  : office365.com
[+] Registered  : plurk.com
[+] Registered  : rambler.ru
[+] Registered  : spotify.com
[+] Registered  : twitter.com
[+] Registered  : wordpress.com
[+] Registered  : xnxx.com
[+] Registered  : xvideos.com
[+] Total Hits  : 12 platforms

 - [3/4] GITHUB COMMIT LEAKS
[+] Real Name   : example
[+] GitHub User : Unlinked
[+] Sample Repo : https://github.com/e9ae9933/GenshinInCradle
[+] Total Hits  : 321842 commits found

 - [4/4] DATA BREACHES (XposedOrNot)
[!] Exposure    : Found in 297 data breaches
[!] Risk Level  : [Critical]
[!] Leaked Data : Email addresses, Names, Physical addresses, Phone numbers, Usernames, Passwords, Dates of birth, Genders, Geographic locations, Employers, Job titles, IP addresses, Vehicle registration numbers, Browser user agents, Device information, Government issued IDs, Customer support tickets, Purchases, Social media profiles, Partial government issued IDs, Instant messenger identities, Vehicle details, Social security numbers, Partial credit card data, Government IDs, Credit cards, Security questions and answers, Profile photos, Marital statuses, Browser user agent details, Private messages, Languages, Account balances, Website activity, Historical passwords, Credit card details

[*] Breach Breakdown:
    [?] Found 297 breaches. List all of them? [y/N]: y
    -> Elance                   (password level: Easy To Crack)
    -> Neteller                 (no password leaked)
    -> LinkedIn                 (password level: Easy To Crack)
    -> Last.fm                  (password level: Easy To Crack)
    -> Tianya                   (no password leaked)
    -> 17173                    (password level: Plaintext)
    -> Stratfor                 (password level: Easy To Crack)
    -> Dropbox                  (password level: Hard To Crack)
    -> Netlog                   (password level: Plaintext)
    -> Disqus                   (password level: Easy To Crack)
    -> HeroesofNewerth          (password level: Plaintext)
    -> WHMCS                    (password level: Exposed)
```

---

## Live HTML Reports

**Massive Complete Recon** can display results in an interactive HTML report with PDF export. The report server runs locally at `127.0.0.1:4444`.

## Modules

### 1. Individual & Identity OSINT

| Module | Description |
| :--- | :--- |
| **Username Recon** | Searches for a username across 70+ major social networks and platforms, with interactive `y/N` pivoting to **GitHub Leaker** when a GitHub profile is found. A match alone does not confirm that two profiles belong to the same person. |
| **Email Footprint** | Checks MX records, `holehe` account hits, GitHub commit leaks, and known data breaches. |
| **Phone Lookup** | Extracts carrier and regional details, evaluates burner/VoIP indicators, checks spam databases, and builds targeted search dorks. |
| **GitHub Leaker** | Extracts real author names and exposed commit emails from public GitHub push events, with optional pivoting to **Email Footprint**. |

### 2. Corporate & Brand Intelligence

| Module | Description |
| :--- | :--- |
| **CNPJ Corporate (BR)** | Retrieves Brazilian company federal status, share capital, and partners (QSA). |
| **Corporate Identity** | Maps official RDAP ownership data and DMARC email authentication policies. |
| **Admin Panel Search** | Probes for administrative login panels using built-in Quick and Complete wordlists during authorized assessments. |
| **ORG Dorks Generator** | Interactive TTY selector for organization search dorks covering documents, configuration files, login portals, and subdomains. |
| **CMS & WAF Technology Inspector** | Detects CMS platforms, WAF/CDN signatures, and HTTP security/OWASP headers. |
| **Massive Complete Recon** | Automated OSINT pipeline that consolidates reconnaissance findings into a local HTML report server. |

### 3. Network & Infrastructure Reconnaissance

| Module | Description |
| :--- | :--- |
| **Domain & Subdomains** | Maps DNS records (A, MX, NS, TXT/SPF) and discovers subdomains passively, with target selection and `y/N` pivoting to **CMS & WAF Technology Inspector**, **Fast Web Vuln Scanner**, and **Shodan Host Recon**. |
| **Shodan Host Recon** | Enumerates open ports, services, and CPEs, checks vulnerability references, and supports optional active Nmap scanning. |
| **IP Geolocation & ASN** | Extracts approximate geographic coordinates, ISP details, and BGP ASN information. |
| **BSSID / MAC Inspector** | Identifies hardware vendors via OUI lookup and inspects MAC/BSSID address properties. |
| **Fast Web Vuln Scanner (VulnSpider)** | Performs CVE lookups, CORS misconfiguration checks, and exposure checks with `y/N` pivoting to **Shodan Host Recon** *(note: currently disabled on `main` even if shown in the HUD)*. |

### 4. Metadata & File Forensics

| Module | Description |
| :--- | :--- |
| **File Metadata** | Extracts embedded metadata from local files, including EXIF tags, author/software details, dimensions, and GPS coordinates when present. |

### 5. Utilities & Configuration

| Utility | Description |
| :--- | :--- |
| **API Key Manager** | Manages optional third-party API credentials for supported integrations. |

---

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

[MIT License](LICENSE)
