# Skills / Playbook Agent

**[Orang lain]** — playbook di bawah ini karya komunitas, kami hanya
mengumpulkan dan memakainya. Sumbernya dirinci di bagian
[Sumber playbook](#sumber-playbook). Adaptasi kami hanya penamaan ulang
lokal (prefix `abh-`), diberi label [Adaptasi/improve] di tempatnya.

Agent dibantu kumpulan playbook per kelas kerentanan (100+ skill) supaya
hunt-nya sistematis, bukan asal coba. Garis besarnya:

## Metodologi

- Bug bounty workflow & mindset
- Triage & validasi temuan
- Bug chaining (menggabungkan bug kecil jadi dampak besar)
- Penulisan report per platform
- Evidence hygiene: capture & redaksi bukti

## Recon

- Web2 recon pipeline
- JavaScript analysis (endpoint, secret, request signing)
- Shadow/zombie API discovery
- Subdomain & permukaan cloud

## Kelas bug web/API

IDOR/BOLA, account takeover, auth bypass, MFA bypass, forgot password,
JWT, OAuth, SAML/SSO, GraphQL, gRPC, WebSocket, CORS, CSRF, clickjacking,
XSS, SQLi, NoSQLi, SSRF, SSTI, XXE, LFI/path traversal, file upload,
open redirect, host header, HTTP request smuggling, cache poisoning,
race condition, business logic, brute force/rate limit, deserialization,
DOM clobbering/postMessage, HTML injection, source leak, shadow API.

## Framework & stack spesifik

Next.js/SSR, Node.js, Laravel, Spring Boot, ASP.NET, SharePoint,
Kubernetes/Docker, CI/CD pipeline, cloud IAM.

## Web3

- Smart contract audit (Solidity & program Solana)
- Akuntansi vault/staking, oracle/pricing, signature & replay
- Meme coin / token security audit
- Fork test sebagai standar pembuktian

## Mobile & client

- Android/iOS pentest dasar, analisis statis APK/IPA
- Reverse engineering request signing / anti-bot token di client

## AI / LLM

- LLM red-team, RAG/vector weakness, MCP server audit, agentic app audit

## Sumber playbook

Playbook yang dipakai berasal dari repo komunitas berikut. Kredit dan
lisensi tetap milik penulis aslinya — repo ini tidak menyalin ulang isi
playbook tersebut, hanya mencatat kategorinya.

- [Orang lain] Claude-BugHunter — https://github.com/elementalsouls/Claude-BugHunter
- [Orang lain] Agentic-Bug-Hunter — https://github.com/awarexone/Agentic-Bug-Hunter
  ([Adaptasi/improve] subskill-nya kami rename lokal dengan prefix `abh-`
  supaya tidak bentrok nama; isinya tetap karya penulis aslinya.)
- [Orang lain] cloudflare-security-audit — https://github.com/cloudflare/security-audit-skill
- [Orang lain] lufox-security-audit — https://github.com/lufox-digital/security-audit-skill
- [Orang lain] cdmx-security-review — https://github.com/cdmx-in/security-review
