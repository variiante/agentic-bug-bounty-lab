# Workflow Hunt

Dokumen ini **[Dari kami]** — susunan workflow yang kami pakai sendiri,
ditulis dari pengalaman kerja kami. Tools/skill pihak lain yang dipakai di
dalamnya tetap **[Orang lain]** dan dirinci sumbernya di
[Sumber & atribusi](sources.md).

## 1. Pilih & nilai program

Kriteria utama bukan besar hadiah, tapi **apakah programnya bisa benar-benar
ditembus secara sah** dan apakah timnya kredibel membayar:

- Ada jalur daftar akun sendiri? (email saja / butuh nomor negara tertentu /
  invite-only / enterprise tanpa self-serve)
- Permukaan segar atau belum diaudit? Program baru, fitur baru, kontrak baru
  yang baru di-deploy biasanya lebih penetrable daripada target tua yang
  sudah di-hunt ribuan orang.
- Scope jelas? Ada exclusions dan known issues yang ditulis eksplisit?
- Ada riwayat pembayaran / respons triage yang masuk akal?

## 2. Baca aturan sebelum recon

- In-scope vs out-of-scope assets
- Kelas bug yang diterima dan yang ditolak (mis. clickjacking, missing
  header, scanner report mentah)
- Rate limit, header identifikasi khusus, jam testing
- Larangan: DoS, brute force, social engineering, akses data pengguna lain
- Jalur submit dan format report yang diminta

## 3. Recon & pemetaan

Sesuai scope saja. Urutan umum untuk target web:

```text
scope & assets -> subdomain -> DNS resolve -> HTTP probing
-> crawling & URL historis -> analisis JS -> parameter
-> content discovery -> vuln scanning terarah
```

Untuk Web3: baca dokumentasi + audit sebelumnya, petakan kontrak dan fungsi
yang bisa dipanggil publik, catat siapa yang harus co-sign, lalu audit lokal.

Untuk mobile/client: analisis statis dulu (endpoint API, secret di client,
penyimpanan lokal), baru pengujian API dengan akun sendiri.

## 4. Hipotesis per kelas bug

Jangan fuzz membabi buta. Buat daftar hipotesis, misalnya:

- Otorisasi: ganti ID/resource milik akun B dari akun A (IDOR/BOLA)
- Autentikasi: reset password, OTP, session, JWT, OAuth flow
- Business logic: kupon, saldo, kuota, race condition, state machine
- Injeksi & rendering: XSS, SQLi, SSRF, SSTI, file upload
- Web3: akuntansi deposit/withdraw, pricing/oracle, signature replay/expiry,
  binding aset-ke-pool, akses fungsi admin
- Client: secret tertanam, kredensial plaintext, verifikasi yang hanya di UI

## 5. Buktikan

Standar minimum sebelum report:

- Web/API: reproduksi bersih dengan akun sendiri, request/response tersimpan,
  langkah reproduksi bisa diulang orang lain.
- Web3: fork test / simulasi terhadap state atau bytecode yang ter-deploy,
  angka dampak terukur, bukan sekadar "seharusnya bisa".
- Client: PoC lokal yang menunjukkan data/secret benar-benar bisa dibaca.

Kalau hipotesis mati di tengah jalan, catat kenapa mati. Itu bagian dari
hasil, bukan kegagalan yang disembunyikan.

## 6. Triage internal

- Ini duplikat / known issue yang sudah ditulis program?
- Dampak nyata untuk pengguna/program, atau cuma teori?
- Prasyaratnya apa? (akun, saldo, peran khusus, interaksi korban)
- Severity menurut definisi program, bukan menurut perasaan.

## 7. Report & follow-up

- Satu root cause = satu report.
- Judul jelas, ringkasan dampak di paragraf pertama.
- Langkah reproduksi bernomor, evidence diredaksi (token/cookie disamarkan).
- Sampaikan batasan dengan jujur: bagian mana yang terbukti, mana yang belum.
- Submit hanya atas persetujuan manusia pemilik akun.
- Jawab pertanyaan triage, retest setelah fix bila diminta, dan patuhi masa
  embargo/disclosure program.
