# Sumber & Atribusi

Setiap item di repo ini diberi label asal-usul:

- **[Orang lain]** — karya pihak lain, kami hanya mengumpulkan/memakai.
  Sumber asli dicantumkan, kredit dan lisensi milik pembuatnya.
- **[Dari kami]** — kami tulis/buat sendiri.
- **[Adaptasi/improve]** — berangkat dari karya orang lain, lalu kami ubah.
  Sumber asli dan apa yang kami ubah sama-sama dicantumkan.

## Skills / playbook — [Orang lain]

Diinstall 2026-12-12 dari 5 repo (116 skill bug bounty):

| Skill | Sumber |
|---|---|
| Claude-BugHunter (85: `bb-*`, `hunt-*`, dll.) | https://github.com/elementalsouls/Claude-BugHunter |
| Agentic-Bug-Hunter (26: `agentic-bug-hunter` + `abh-*`) | https://github.com/awarexone/Agentic-Bug-Hunter |
| cloudflare-security-audit | https://github.com/cloudflare/security-audit-skill |
| lufox-security-audit | https://github.com/lufox-digital/security-audit-skill |
| cdmx-security-audit / -dast / -fix | https://github.com/cdmx-in/security-review |

Adaptasi kami: subskill Agentic-Bug-Hunter diberi prefix `abh-` supaya tidak
bentrok nama; isi skill tidak kami klaim sebagai karya kami.

Di luar bug bounty, workspace juga memakai skill Anthropic resmi
(https://github.com/anthropics/skills) dan skill Scrapling
(https://github.com/D4Vinci/Scrapling). Sumber 20 skill lain
(remotion_*, anatomy, hairline, motion_design, live_browser_tasks) tidak
tercatat di catatan install kami — jujur saja, itu belum kami ketahui dan
tidak akan kami tebak.

## Daftar tools recon — [Orang lain] + [Adaptasi/improve]

Daftar 100 tools / 16 tahap yang jadi acuan toolkit kami berasal dari
https://bugbounty.beacon.host/#list (@MAXdeg0). Dari daftar itu kami
install dan verifikasi sekitar 65 CLI tools + 12 dataset/wordlist.

Dataset/wordlist yang sumbernya tercatat dari remote repo lokalnya, antara
lain: SecLists (danielmiessler/SecLists), OneListForAll (six2dez/OneListForAll),
PayloadsAllTheThings (swisskyrepo/PayloadsAllTheThings),
n0kovo_subdomains (n0kovo/n0kovo_subdomains), HowToHunt (KathanP19/HowToHunt),
can-i-take-over-xyz (EdOverflow/can-i-take-over-xyz),
bounty-targets-data (arkadiyt/bounty-targets-data),
public-bugbounty-programs (projectdiscovery/public-bugbounty-programs),
nuclei-templates (projectdiscovery/nuclei-templates), Gf-Patterns
(1ndianl33t/Gf-Patterns), dan resolver publik trickest/resolvers.

Tools yang di-clone dari repo resminya antara lain EyeWitness
(RedSiege/EyeWitness), LinkFinder (GerbenJavado/LinkFinder), SecretFinder
(m4ll0k/SecretFinder), ParamSpider (devanshbatham/ParamSpider), S3Scanner
(sa7mon/S3Scanner), cloud_enum (initstring/cloud_enum), dnsvalidator
(vortexau/dnsvalidator), sqlmap (sqlmapproject/sqlmap), masscan
(robertdavidgraham/masscan), massdns (blechschmidt/massdns), reconFTW
(six2dez/reconFTW), Axiom (pry0cc/axiom), dan Smap (s0md3v/Smap).

URL upstream tiap tool sudah diverifikasi satu per satu pada 2026-12-14
dari bukti lokal (catatan install, module cache Go, metadata paket Python,
git remote clone) yang dicocokkan ke API GitHub — repo resmi, bukan fork,
deskripsi cocok. Rinciannya ada di tabel sumber tools pada topik tools.

Yang masih belum terverifikasi hanya lisensi beberapa item, dan itu ditulis
apa adanya, tidak ditebak: OneListForAll dan Assetnote wordlists (lisensi
tidak dinyatakan di sumber yang kami cek), waybackurls (tidak ada file
LICENSE), xnLinkFinder (lisensi tidak terdeteksi), dan amass (lisensi
NOASSERTION di API GitHub).

Adaptasi kami di toolkit: wrapper dan symlink lokal, venv Python, toolchain
Go lokal, dan penyesuaian runtime supaya tools jalan di mesin kami. Itu
adaptasi instalasi, bukan klaim memperbaiki tools-nya.

## Dari kami — [Dari kami]

- Prinsip kerja & aturan main hunt di README (scope dulu, buktikan dulu
  baru report, akun sendiri, severity jujur)
- Susunan workflow hunt dan kriteria penilaian program
- Template report, penilaian target, dan catatan hunt
- Kurasi, pengelompokan, dan catatan pemakaian di repo ini

## Adaptasi/improve — [Adaptasi/improve]

- Pipeline recon contoh: urutan dasarnya dari daftar acuan di atas dan
  pipeline yang kami pakai sehari-hari; kami tambahkan pengaman
  konfirmasi scope dan penanganan resolvers sebelum dijalankan.
- Prefix `abh-` pada subskill Agentic-Bug-Hunter (penamaan ulang lokal).
- Wrapper instalasi lokal untuk beberapa tools (lihat di atas).
