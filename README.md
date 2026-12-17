# Agentic Bug Bounty Lab

Catatan garis besar tentang workflow riset keamanan / bug bounty yang kami
kerjakan: manusia menentukan target dan keputusan akhir, AI agent membantu
riset, pemetaan, audit kode, pembuktian temuan, dan penulisan report.

Repo ini **bukan** tempat menyimpan temuan privat, kredensial, catatan target,
atau report yang belum dipublikasikan. Isinya hanya metodologi umum, daftar
tools, dan template yang aman dibagikan.

Tools, skill, dan referensi yang akan disebut di repo ini sebagian besar
**bukan buatan kami** — kami mengumpulkan, mengelompokkan, dan mencatat cara
kami memakainya, dan kreditnya milik pembuat aslinya. Yang memang dari kami,
atau yang sudah kami adaptasi/improve, akan diberi keterangan sebagai
demikian. Lihat [Kredit & atribusi](#kredit--atribusi).

## Fokus riset

- **Web & API** — autentikasi, otorisasi (IDOR/BOLA), business logic,
  GraphQL, JWT/OAuth, upload, SSRF, XSS, dan kelas bug web umum lainnya.
- **Web3 / smart contract** — audit kode lokal, fork test, simulasi transaksi,
  akuntansi vault/staking, oracle, dan binding antar-akun/aset.
- **Mobile & client** — analisis statis aplikasi, API yang dipakai client,
  penyimpanan kredensial lokal, dan reverse engineering dasar.
- **Cloud & CI/CD** — miskonfigurasi, kebocoran secret, dan permukaan
  deployment yang memang masuk scope program.
- **AI / LLM features** — prompt injection, tool misuse, dan kebocoran data
  pada fitur AI yang diizinkan untuk diuji.

## Prinsip kerja

1. **Scope dulu, baru sentuh target.** Baca policy, scope, exclusions, dan
   batasan testing sebelum recon. Bug valid di luar scope = tidak bernilai.
2. **Buktikan dulu, baru report.** Setiap temuan divalidasi dengan PoC lokal,
   fork test, atau simulasi — bukan output mentah dari AI/scanner.
3. **Akun sendiri saja.** Pengujian autentikasi memakai akun dummy milik
   sendiri (attacker/victim sama-sama akun sendiri).
4. **Jangan sentuh data orang lain.** Tidak mengakses, mengubah, atau
   mengekstrak data pengguna nyata. Bukti cukup secukupnya.
5. **Hormati batas program.** Rate limit, header khusus, larangan DoS /
   brute force / social engineering, dan aturan lain dari program diikuti.
6. **Severity jujur.** Sampaikan prasyarat dan batasan temuan apa adanya,
   jangan mengklaim dampak yang belum terukur.
7. **Keputusan akhir di manusia.** Target, submission, dan komunikasi dengan
   program selalu atas persetujuan pemilik akun.

## Workflow ringkas

```text
Pilih program
  -> baca policy / scope / exclusions
  -> nilai akses: bisa daftar akun sendiri? permukaan segar/unaudited?
  -> recon & pemetaan permukaan (sesuai scope)
  -> hipotesis bug per kelas kerentanan
  -> buktikan: PoC lokal / fork / simulasi
  -> triage: duplikat? known issue? dampak nyata?
  -> tulis report + evidence yang sudah diredaksi
  -> submit atas persetujuan manusia
  -> tunggu triage, jawab pertanyaan, retest bila diminta
```

## Roadmap topik

Repo ini dibangun bertahap, satu topik per push:

- [x] Overview & prinsip kerja
- [x] [Sumber & atribusi](docs/sources.md)
- [x] [Workflow hunt](docs/workflow.md)
- [x] [Tools recon & audit](docs/tools.md)
- [x] [Skills / playbook per kelas bug](docs/skills.md)
- [x] [Standar reporting & template](docs/reporting.md)
- [x] [Contoh pipeline recon](scripts/recon-pipeline.sh)

## Yang sengaja tidak ada di sini

- Nama target yang sedang di-hunt dan catatan per target
- Temuan, PoC, atau report yang belum dipublikasikan program
- Token, API key, password, seed phrase, private key, cookie/session
- Alamat wallet, email pribadi, dan data identitas lain
- Payload yang ditujukan ke target tertentu

## Kredit & atribusi

Asal-usul tiap item di repo ini ditulis apa adanya, dengan tiga label:

- **[Orang lain]** — karya pihak lain yang kami kumpulkan/pakai, misalnya
  tools, skill/playbook, dan dataset. Sumber aslinya dicantumkan; hak cipta
  dan lisensinya tetap milik pembuat/maintainer-nya, bukan kami.
- **[Dari kami]** — kami tulis/buat sendiri, misalnya prinsip kerja,
  susunan workflow, template, dan catatan kurasi di repo ini.
- **[Adaptasi/improve]** — berangkat dari karya orang lain lalu kami ubah,
  misalnya pipeline contoh dan penamaan ulang lokal. Sumber aslinya dan apa
  yang kami ubah sama-sama diberi keterangan.

README ini sendiri **[Dari kami]**, kecuali tools/skill/dataset yang disebut
di dalamnya adalah **[Orang lain]** dan akan dirinci sumbernya di topik
masing-masing.

Kalau kamu pembuat salah satu tools/referensi yang disebut dan merasa kredit
atau penyebutannya kurang tepat, silakan buka issue — akan kami perbaiki.

## Lisensi

Konten **[Dari kami]** di repo ini dilisensikan di bawah [MIT License](LICENSE).
Tools, skill, dataset, dan referensi **[Orang lain]** tetap tunduk pada
lisensi pembuat aslinya masing-masing — lihat [docs/sources.md](docs/sources.md).
