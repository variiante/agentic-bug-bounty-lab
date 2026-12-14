# Tools

Toolkit CLI yang dipakai sehari-hari (sekitar 65 tools terinstall dan
terverifikasi jalan, plus dataset/wordlist). Daftar ini garis besar per
kategori — bukan berarti semuanya dijalankan ke setiap target. Pilihan tool
mengikuti scope dan aturan program.

Semua tools dan dataset di bawah ini adalah karya orang lain yang kami
kumpulkan dan pakai — bukan buatan kami. Kredit, hak cipta, dan lisensi
tetap milik pembuat/maintainer aslinya; tautan ke repo resmi masing-masing
tools dicantumkan sebagai sumbernya.

## Scope & assets

`asnmap`, `mapcidr`, `metabigor`, `tlsx`, `cdncheck`

## Subdomain & DNS

`subfinder`, `amass`, `assetfinder`, `findomain`, `chaos`,
`github-subdomains`, `alterx`, `puredns`, `dnsx`, `shuffledns`, `massdns`,
`dnsvalidator`

## HTTP probing & port

`httpx`, `gowitness`, `eyewitness`, `wafw00f`, `naabu`, `nmap`, `masscan`,
`rustscan`

## Crawling & URL

`katana`, `gau`, `waybackurls`, `waymore`, `hakrawler`, `gospider`,
`urlfinder`, `uro`, `unfurl`, `gf`

## JavaScript & secrets

`linkfinder`, `secretfinder`, `jsluice`, `xnlinkfinder`, `subjs`,
`sourcemapper`, `trufflehog`, `gitleaks`, `git-hound`

## Parameter & content discovery

`arjun`, `paramspider`, `x8`, `ffuf`, `feroxbuster`, `dirsearch`,
`gobuster`, `kiterunner`

## Vuln scanning terarah

`nuclei` (+ templates), `dalfox`, `sqlmap`, `subzy`, `interactsh`

Hasil scanner tidak pernah langsung jadi report — selalu divalidasi manual
dan dibuktikan dulu.

## Cloud & kebocoran

`cloud_enum`, `s3scanner`, `uncover`

## Automation & pendukung

`bbot`, `osmedeus`, `anew`, `notify`, `pdtm`

## Web3 / smart contract

- Foundry (`forge`, `cast`, `anvil`) untuk fork test dan simulasi
- Explorer & API publik chain untuk membaca state (read-only)
- Audit report dan dokumentasi protokol sebagai bahan pemetaan

## Dataset & wordlist

SecLists, Assetnote wordlists, OneListForAll, n0kovo subdomains,
PayloadsAllTheThings, nuclei-templates, daftar resolver publik,
can-i-take-over-xyz, dan dataset program bug bounty publik.

## Contoh pipeline recon generik

```bash
# Ganti target.com dengan aset yang tertulis in-scope.
# Hormati rate limit program; jangan jalankan ke aset di luar scope.
subfinder -d target.com -all -silent | anew subs.txt
puredns resolve subs.txt -r resolvers.txt -w resolved.txt
httpx -l resolved.txt -sc -title -td -o live.txt
katana -list live.txt -jc -silent | anew urls.txt
gau --subs target.com | anew urls.txt
nuclei -l live.txt -s medium,high,critical -o findings.txt
```

Versi script-nya ada di [scripts/recon-pipeline.sh](../scripts/recon-pipeline.sh),
lengkap dengan pengaman konfirmasi scope sebelum jalan.

## Tabel sumber terverifikasi

Sumber resmi tiap tool/dataset di bawah diverifikasi 2026-12-14 dari bukti
install lokal yang dicocokkan ke repo resminya (bukan fork, deskripsi cocok).
Lisensi yang belum terverifikasi ditulis apa adanya.

| Tool/item | Label | Sumber resmi | Lisensi | Catatan adaptasi kami |
|---|---|---|---|---|
| pdtm | [Orang lain] | [projectdiscovery/pdtm](https://github.com/projectdiscovery/pdtm) | MIT | Dipakai apa adanya sebagai installer tools ProjectDiscovery |
| asnmap | [Orang lain] | [projectdiscovery/asnmap](https://github.com/projectdiscovery/asnmap) | MIT | — |
| mapcidr | [Orang lain] | [projectdiscovery/mapcidr](https://github.com/projectdiscovery/mapcidr) | MIT | — |
| tlsx | [Orang lain] | [projectdiscovery/tlsx](https://github.com/projectdiscovery/tlsx) | MIT | — |
| cdncheck | [Orang lain] | [projectdiscovery/cdncheck](https://github.com/projectdiscovery/cdncheck) | MIT | — |
| subfinder | [Orang lain] | [projectdiscovery/subfinder](https://github.com/projectdiscovery/subfinder) | MIT | — |
| alterx | [Orang lain] | [projectdiscovery/alterx](https://github.com/projectdiscovery/alterx) | MIT | — |
| dnsx | [Orang lain] | [projectdiscovery/dnsx](https://github.com/projectdiscovery/dnsx) | MIT | — |
| shuffledns | [Orang lain] | [projectdiscovery/shuffledns](https://github.com/projectdiscovery/shuffledns) | GPL-3.0 | — |
| httpx | [Orang lain] | [projectdiscovery/httpx](https://github.com/projectdiscovery/httpx) | MIT | Ini httpx ProjectDiscovery (Go), bukan library Python httpx |
| naabu | [Orang lain] | [projectdiscovery/naabu](https://github.com/projectdiscovery/naabu) | MIT | libpcap-dev tidak terinstall; scan CONNECT saja |
| katana | [Orang lain] | [projectdiscovery/katana](https://github.com/projectdiscovery/katana) | MIT | — |
| urlfinder | [Orang lain] | [projectdiscovery/urlfinder](https://github.com/projectdiscovery/urlfinder) | MIT | — |
| nuclei | [Orang lain] | [projectdiscovery/nuclei](https://github.com/projectdiscovery/nuclei) | MIT | — |
| interactsh-client | [Orang lain] | [projectdiscovery/interactsh](https://github.com/projectdiscovery/interactsh) | MIT | Nama binary `interactsh-client`, nama repo `interactsh` (server + client library) |
| uncover | [Orang lain] | [projectdiscovery/uncover](https://github.com/projectdiscovery/uncover) | MIT | Butuh API key search engine saat runtime |
| notify | [Orang lain] | [projectdiscovery/notify](https://github.com/projectdiscovery/notify) | MIT | Butuh konfigurasi provider saat runtime |
| chaos-client | [Adaptasi/improve] | [projectdiscovery/chaos-client](https://github.com/projectdiscovery/chaos-client) | MIT | Adaptasi penamaan lokal: symlink `bin/chaos -> chaos-client`; isi tool tidak diubah |
| nuclei-templates | [Orang lain] | [projectdiscovery/nuclei-templates](https://github.com/projectdiscovery/nuclei-templates) | MIT | Diambil via shallow git clone karena `nuclei -update-templates` timeout; isi template tidak diubah |
| metabigor | [Adaptasi/improve] | https://github.com/j3ssie/metabigor | MIT | Wrapper lokal `bin/metabigor` menyetel `ASSUME_NO_MOVING_GC_UNSAFE_RISK_IT_WITH=go1.27` lalu exec `metabigor-real` (tanpa itu panic di Go 1.27) |
| assetfinder | [Orang lain] | https://github.com/tomnomnom/assetfinder | MIT | Dipakai apa adanya |
| anew | [Orang lain] | https://github.com/tomnomnom/anew | MIT | Dipakai apa adanya |
| waybackurls | [Orang lain] | https://github.com/tomnomnom/waybackurls | Tidak dinyatakan (repo tanpa file LICENSE; API `license=null`) | Dipakai apa adanya |
| unfurl | [Orang lain] | https://github.com/tomnomnom/unfurl | MIT | Dipakai apa adanya |
| gf | [Orang lain] | https://github.com/tomnomnom/gf | MIT | Dipakai apa adanya; pola-nya dari Gf-Patterns (baris berikut) |
| Gf-Patterns | [Adaptasi/improve] | https://github.com/1ndianl33t/Gf-Patterns | MIT | 14 file pola `*.json` disalin ke folder konfigurasi gf di home; isi pola tidak diubah |
| github-subdomains | [Orang lain] | https://github.com/gwen001/github-subdomains | MIT | Dipakai apa adanya (butuh token GitHub saat runtime) |
| puredns | [Orang lain] | https://github.com/d3mondev/puredns | GPL-3.0 | Dipakai apa adanya; membungkus massdns saat runtime adalah desain tool-nya, bukan adaptasi kami |
| gowitness | [Orang lain] | https://github.com/sensepost/gowitness | GPL-3.0 | Dipakai apa adanya (screenshot butuh Chrome saat runtime) |
| gau | [Orang lain] | https://github.com/lc/gau | MIT | Dipakai apa adanya |
| hakrawler | [Orang lain] | https://github.com/hakluke/hakrawler | GPL-3.0 | Dipakai apa adanya |
| gospider | [Orang lain] | https://github.com/jaeles-project/gospider | MIT | Dipakai apa adanya |
| subjs | [Orang lain] | https://github.com/lc/subjs | MIT | Dipakai apa adanya |
| ffuf | [Orang lain] | https://github.com/ffuf/ffuf | MIT | Dipakai apa adanya |
| gobuster | [Orang lain] | https://github.com/OJ/gobuster | Apache-2.0 | Dipakai apa adanya |
| dalfox | [Orang lain] | https://github.com/hahwul/dalfox | MIT | Dipakai apa adanya |
| subzy | [Orang lain] | https://github.com/PentestPad/subzy | GPL-2.0 | Dipakai apa adanya |
| trufflehog | [Orang lain] | https://github.com/trufflesecurity/trufflehog | AGPL-3.0 | Dipakai apa adanya; jalur install via release resmi karena `go install` gagal (replace directives di go.mod upstream) |
| gitleaks | [Orang lain] | https://github.com/gitleaks/gitleaks | MIT | Dipakai apa adanya; link resmi saat ini `gitleaks/gitleaks` |
| git-hound | [Orang lain] | https://github.com/tillson/git-hound | MIT | Dipakai apa adanya (butuh token GitHub saat runtime) |
| jsluice | [Orang lain] | https://github.com/BishopFox/jsluice | MIT | Dipakai apa adanya |
| sourcemapper | [Orang lain] | https://github.com/denandz/sourcemapper | BSD-3-Clause | Dipakai apa adanya |
| kiterunner | [Adaptasi/improve] | https://github.com/assetnote/kiterunner | AGPL-3.0 | Symlink lokal `kr -> kiterunner` di `bin/`; binary-nya sendiri apa adanya |
| amass | [Orang lain] | https://github.com/owasp-amass/amass | NOASSERTION (GitHub API tidak mengenali lisensinya; tidak ditebak) | Dipakai apa adanya |
| osmedeus | [Orang lain] | https://github.com/j3ssie/osmedeus | MIT | Binary apa adanya; runtime base/workflows upstream tidak diinstall, jadi scan belum siap out-of-the-box |
| smap | [Orang lain] | https://github.com/s0md3v/Smap | AGPL-3.0 | Dipakai apa adanya dari release resmi |
| wafw00f | [Orang lain] | https://github.com/EnableSecurity/wafw00f | BSD-3-Clause | Symlink `bin/wafw00f` ke entrypoint venv |
| uro | [Orang lain] | https://github.com/s0md3v/uro | Apache-2.0 | Symlink venv |
| arjun | [Orang lain] | https://github.com/s0md3v/Arjun | AGPL-3.0 (GitHub); metadata paket menyebut GPLv3 | Symlink venv |
| paramspider | [Orang lain] | https://github.com/devanshbatham/ParamSpider | MIT | Di-pip-install dari clone lokal; symlink venv |
| dirsearch | [Orang lain] | https://github.com/maurosoria/dirsearch | GPL-2.0 menurut metadata paket; GitHub tidak mendeteksi file LICENSE di repo | Symlink venv |
| dnsvalidator | [Orang lain] | https://github.com/vortexau/dnsvalidator | GPL-3.0 | Di-pip-install dari clone dengan `--no-deps` (dependensi dipasang terpisah); symlink venv |
| waymore | [Orang lain] | https://github.com/xnl-h4ck3r/waymore | MIT | Symlink venv |
| xnLinkFinder | [Orang lain] | https://github.com/xnl-h4ck3r/xnLinkFinder | Tidak terdeteksi (metadata paket tanpa lisensi; GitHub `license: null`) | Symlink venv; file config lokal dibuat saat pertama jalan |
| bbot | [Orang lain] | https://github.com/blacklanternsecurity/bbot | AGPL-3.0 | Symlink venv; file config lokal dibuat saat pertama jalan |
| s3scanner | [Orang lain] | https://github.com/sa7mon/S3Scanner | MIT (repo saat ini); metadata paket versi terinstall: License UNKNOWN | Symlink venv + alias `bin/S3Scanner` ke entrypoint yang sama. Yang dipakai paket Python 2.0.2 dari PyPI, bukan clone Go |
| LinkFinder | [Orang lain] | https://github.com/GerbenJavado/LinkFinder | MIT | Wrapper `bin/linkfinder` + `bin/LinkFinder` menjalankan clone dengan python venv; jsbeautifier dipasang terpisah |
| SecretFinder | [Orang lain] | https://github.com/m4ll0k/SecretFinder | GPL-3.0 | Wrapper `bin/secretfinder` + `bin/SecretFinder`; dependensi dipasang terpisah |
| sqlmap | [Orang lain] | https://github.com/sqlmapproject/sqlmap | GPL-2.0-or-later (file LICENSE di clone; GitHub: NOASSERTION) | Wrapper `bin/sqlmap` |
| cloud_enum | [Orang lain] | https://github.com/initstring/cloud_enum | MIT | Wrapper `bin/cloud_enum`; dependensi dipasang terpisah |
| EyeWitness | [Orang lain] | https://github.com/RedSiege/EyeWitness | GPL-3.0 | Wrapper `bin/eyewitness` + `bin/EyeWitness`; dependensi dipasang terpisah; screenshot butuh browser yang belum terpasang |
| reconFTW | [Orang lain] | https://github.com/six2dez/reconftw | MIT | Cloned-only: installer apt-nya tidak dijalankan, dependensi eksternal belum terpasang; wrapper `bin/reconftw` + symlink alias `bin/reconFTW` |
| massdns | [Orang lain] | https://github.com/blechschmidt/massdns | GPL-3.0 | Build dari source (`make`), binary disalin ke `bin/massdns` — adaptasi instalasi |
| Findomain | [Orang lain] | https://github.com/Findomain/Findomain | GPL-3.0 | Release binary resmi disalin ke `bin/findomain` |
| RustScan | [Orang lain] | https://github.com/bee-san/RustScan | GPL-3.0 | Release binary resmi disalin ke `bin/rustscan` |
| feroxbuster | [Orang lain] | https://github.com/epi052/feroxbuster | MIT | Release binary resmi disalin ke `bin/feroxbuster` |
| x8 | [Orang lain] | https://github.com/Sh1Yo/x8 | GPL-3.0 | Release binary resmi disalin ke `bin/x8` |
| Nmap | [Orang lain] | https://nmap.org (tarball https://nmap.org/dist/nmap-7.95.tar.bz2) | Nmap Public Source License 0.95 (file `LICENSE` di source lokal; https://nmap.org/npsl/) | Build dari source (`./configure --without-zenmap`, prefix lokal); `bin/nmap`/`ncat`/`nping` symlink ke `nmap-install/bin/` — adaptasi instalasi |
| masscan | [Orang lain] | https://github.com/robertdavidgraham/masscan | AGPL-3.0 | Build dari source (`make`), binary disalin ke `bin/masscan` — adaptasi instalasi |
| resolvers.txt | [Orang lain] | https://github.com/trickest/resolvers | MIT | File dataset dipakai apa adanya sebagai daftar resolver |
| bounty-targets-data | [Orang lain] | https://github.com/arkadiyt/bounty-targets-data | MIT | Clone lokal sebagai data referensi scope program |
| can-i-take-over-xyz | [Orang lain] | https://github.com/EdOverflow/can-i-take-over-xyz | CC-BY-4.0 | Clone lokal sebagai data referensi fingerprint takeover |
| SecLists | [Orang lain] | https://github.com/danielmiessler/SecLists | MIT | Clone lokal sebagai wordlist referensi |
| OneListForAll | [Orang lain] | https://github.com/six2dez/OneListForAll | BELUM TERVERIFIKASI — GitHub API `license: null` dan tidak ada file LICENSE di root clone lokal | Clone lokal sebagai wordlist referensi; lisensi jangan ditulis sebelum dicek ke repo/README resminya |
| n0kovo_subdomains | [Orang lain] | https://github.com/n0kovo/n0kovo_subdomains | GPL-3.0 | Clone lokal sebagai wordlist referensi |
| PayloadsAllTheThings | [Orang lain] | https://github.com/swisskyrepo/PayloadsAllTheThings | MIT | Clone lokal sebagai referensi payload |
| Assetnote wordlists (subset) | [Orang lain] | https://wordlists.assetnote.io | BELUM TERVERIFIKASI — lisensi tidak tercatat di bukti lokal | Kami hanya mengambil subset 8 file (best-dns, 2m-subdomains, raft-large dirs/files, httparchive 2026_02_27) — seleksi subset adalah kurasi kami, isinya tetap karya Assetnote |
| public-bugbounty-programs | [Orang lain] | https://github.com/projectdiscovery/public-bugbounty-programs | MIT | Clone lokal sebagai data referensi daftar program |
| HowToHunt | [Orang lain] | https://github.com/KathanP19/HowToHunt | GPL-3.0 | Clone lokal sebagai referensi metodologi |
| Axiom | [Orang lain] | https://github.com/pry0cc/axiom | MIT | Clone lokal referensi saja — belum disetup (butuh cloud fleet/akun), tidak dijalankan |
