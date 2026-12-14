# Standar Report & Evidence

**[Dari kami]** — standar dan template di topik ini kami tulis sendiri
berdasarkan cara kami bekerja.

## Aturan dasar

- **Buktikan dulu.** Tidak ada report dari output scanner/AI mentah.
- **Satu root cause, satu report.** Jangan menggabungkan bug yang tidak
  berhubungan; jangan memecah satu bug jadi banyak report.
- **Jujur soal batasan.** Tulis prasyarat, bagian yang terbukti, dan bagian
  yang belum terukur. Klaim berlebihan merusak kredibilitas.
- **Redaksi evidence.** Samarkan token, cookie, API key, dan data pribadi
  di screenshot/log sebelum dilampirkan.
- **Data orang lain bukan evidence.** Cukup buktikan dengan akun sendiri.

## Struktur report

1. **Judul** — kelas bug + lokasi + dampak, satu baris.
2. **Ringkasan** — apa bug-nya, siapa yang terdampak, seberapa parah.
3. **Prasyarat** — akun/peran/saldo/interaksi yang dibutuhkan penyerang.
4. **Langkah reproduksi** — bernomor, bisa diulang dari nol.
5. **Evidence** — request/response, tx simulasi, atau output PoC yang
   sudah diredaksi.
6. **Dampak** — skenario nyata, bukan skenario terburuk yang mustahil.
7. **Saran perbaikan** — singkat dan spesifik bila memungkinkan.
8. **Catatan batasan** — apa yang tidak diuji / belum terukur.

Template siap pakai:
[report](../templates/report-template.md),
[penilaian target](../templates/target-assessment.md),
[catatan hunt](../templates/hunt-notes.md).

## Setelah submit

- Catat tanggal submit dan janji waktu respons program.
- Jangan follow-up berulang sebelum tenggat yang dijanjikan lewat.
- Jawab pertanyaan triage dengan bukti tambahan, bukan debat severity.
- Retest hanya bila diminta / diizinkan program.
- Publikasi write-up hanya setelah izin program dan masa embargo selesai.
