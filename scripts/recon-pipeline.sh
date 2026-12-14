#!/usr/bin/env bash
# Contoh pipeline recon generik.
#
# [Adaptasi/improve] Urutan dasar pipeline ini berangkat dari daftar tools
# recon https://bugbounty.beacon.host/#list (@MAXdeg0) dan pipeline yang
# kami pakai sehari-hari. Tools-nya sendiri karya orang lain (sumber tiap
# tool ada di docs/tools.md); yang kami tambahkan adalah pengaman konfirmasi
# scope di bawah dan penanganan resolvers.
#
# HANYA jalankan ke aset yang tertulis in-scope di program bug bounty,
# lab sendiri, atau sistem milik sendiri. Hormati rate limit program.
#
# Pemakaian:
#   SCOPE_CONFIRMED=1 ./recon-pipeline.sh target.com
set -euo pipefail

if [[ "${SCOPE_CONFIRMED:-}" != "1" ]]; then
  echo "Berhenti: set SCOPE_CONFIRMED=1 hanya setelah membaca policy & scope program." >&2
  exit 1
fi

DOMAIN="${1:?pemakaian: SCOPE_CONFIRMED=1 $0 <domain-in-scope>}"
OUT="recon-${DOMAIN}"
mkdir -p "$OUT"
cd "$OUT"

# 1. Enumerasi subdomain pasif
subfinder -d "$DOMAIN" -all -silent | anew subs.txt

# 2. Resolve DNS (sediakan resolvers.txt sendiri)
if [[ -f ../resolvers.txt ]]; then
  puredns resolve subs.txt -r ../resolvers.txt -w resolved.txt
else
  cp subs.txt resolved.txt
fi

# 3. Probing HTTP
httpx -l resolved.txt -sc -title -td -o live.txt

# 4. URL dari crawling + arsip
katana -list live.txt -jc -silent | anew urls.txt
gau --subs "$DOMAIN" | anew urls.txt

# 5. Scanning terarah (hasilnya wajib divalidasi manual)
nuclei -l live.txt -s medium,high,critical -o findings.txt

echo "Selesai. Hasil di $OUT/ — validasi manual sebelum jadi temuan."
