# Node.js

| Information | Value |
| ------------ | ----- |
| Estimated Time | 5–10 minutes |
| Difficulty | Beginner |
| Platform | Android |
| Last Updated | July 2026 |
| Language | Bahasa Indonesia |

---

## On This Page

- [Overview](#overview)
- [Requirements](#requirements)
- [Quick Setup](#quick-setup)
- [Manual Installation](#manual-installation)
- [Verification](#verification)
- [Troubleshooting](#troubleshooting)
- [Next Step](#next-step)

---

## Overview

Panduan ini menjelaskan cara menyiapkan **Node.js LTS**, **npm**, **npx**, **Corepack**, dan **pnpm** pada Termux sebagai fondasi lingkungan pengembangan modern.

Setelah menyelesaikan panduan ini, Anda akan memiliki:

- Node.js LTS yang siap digunakan.
- npm dan npx yang telah terpasang.
- Corepack yang telah diaktifkan.
- pnpm yang siap digunakan.
- Lingkungan pengembangan yang siap digunakan untuk dokumentasi berikutnya.

---

## Requirements

Sebelum memulai, pastikan Anda telah:

- Menyelesaikan panduan **01. Setup**.
- Menyelesaikan panduan **02. Git**.
- Memiliki koneksi internet.

---

## Quick Setup

Direkomendasikan bagi pengguna yang ingin menyelesaikan proses instalasi secepat mungkin.

### Install Node.js LTS

```bash
pkg install nodejs-lts -y
```

### Enable Corepack

```bash
corepack enable
```

### Verify pnpm

```bash
pnpm --version
```

Saat pertama kali dijalankan, Corepack akan mengunduh **pnpm** secara otomatis.

Jika muncul:

```text
Corepack is about to download...
Do you want to continue? [Y/n]
```

Tekan **Enter** atau ketik **Y**, kemudian tunggu hingga proses selesai.

---

## Manual Installation

### Step 1 — Install Node.js LTS

Instal Node.js Long Term Support (LTS).

```bash
pkg install nodejs-lts -y
```

Package ini juga akan menginstal:

- npm
- npx
- Corepack

---

### Step 2 — Verify Node.js Installation

Pastikan instalasi berhasil.

```bash
node -v
npm -v
npx -v
corepack --version
```

Seluruh command di atas seharusnya menampilkan nomor versi.

---

### Step 3 — Enable Corepack

Aktifkan Corepack.

```bash
corepack enable
```

Corepack merupakan pengelola package manager modern yang disertakan secara bawaan pada Node.js.

---

### Step 4 — Verify pnpm

Periksa apakah pnpm telah tersedia.

```bash
pnpm --version
```

Saat pertama kali dijalankan, Corepack biasanya akan mengunduh pnpm secara otomatis.

Jika muncul:

```text
Corepack is about to download...
Do you want to continue? [Y/n]
```

Tekan **Enter** atau ketik **Y**, kemudian tunggu hingga proses selesai.

Setelah proses selesai, jalankan kembali:

```bash
pnpm --version
```

Nomor versi pnpm akan ditampilkan.

---

## Verification

### Expected Result

Setelah seluruh langkah selesai:

- Node.js berhasil terpasang.
- npm berhasil digunakan.
- npx berhasil digunakan.
- Corepack berhasil diaktifkan.
- pnpm berhasil digunakan.

Periksa seluruh versi.

```bash
node -v
npm -v
npx -v
corepack --version
pnpm --version
```

Output yang diharapkan serupa dengan berikut.

```text
v24.x.x
11.x.x
11.x.x
0.xx.x
11.x.x
```

---

## Troubleshooting

### node Command Not Found

Pastikan Node.js telah terinstal.

```bash
pkg install nodejs-lts -y
```

---

### pnpm Command Not Found

Aktifkan kembali Corepack.

```bash
corepack enable
```

Kemudian jalankan kembali.

```bash
pnpm --version
```

---

### Corepack Meminta Mengunduh pnpm

Saat pertama kali menjalankan:

```bash
pnpm --version
```

Corepack dapat menampilkan:

```text
Corepack is about to download...
Do you want to continue? [Y/n]
```

Tekan **Enter** atau ketik **Y**, kemudian tunggu hingga proses selesai.

Hal ini merupakan perilaku normal dan hanya terjadi saat pertama kali menggunakan pnpm.

---

## Next Step

Lanjutkan ke panduan berikutnya.

**[04. Neovim (LazyVim)](04-neovim.md)**
