# Git

| Information | Value |
| ------------ | ----- |
| Estimated Time | 10–15 minutes |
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

Panduan ini menjelaskan cara menyiapkan Git sebagai version control system beserta GitHub CLI dan Lazygit pada Termux.

Setelah menyelesaikan panduan ini, Anda akan memiliki:

- Git yang siap digunakan.
- GitHub CLI yang telah terhubung dengan akun GitHub.
- Lazygit untuk workflow Git melalui terminal.
- Identitas Git yang telah dikonfigurasi.
- Lingkungan pengembangan yang siap digunakan untuk dokumentasi berikutnya.

---

## Requirements

Sebelum memulai, pastikan Anda telah:

- Menyelesaikan panduan **01. Setup**.
- Memiliki akun GitHub.
- Memiliki koneksi internet.

---

## Quick Setup

Direkomendasikan bagi pengguna yang ingin menyelesaikan proses instalasi secepat mungkin.

### Configure Package Mirror

```bash
termux-change-repo
```

Pilih:

- Mirror group
- All mirrors

![Mirror Group](../../assets/images/02-git/05-mirror-group.jpg)

![All Mirrors](../../assets/images/02-git/06-all-mirrors.jpg)

---

### Update Package Index

```bash
pkg update
```

---

### Install Git Tools

```bash
pkg install git gh lazygit -y
```

---

### Configure Git Identity

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

---

### Authenticate with GitHub

```bash
gh auth login
```

---

## Manual Installation

### Step 1 — Configure Package Mirror

Jalankan:

```bash
termux-change-repo
```

Pilih **Mirror group**.

![Mirror Group](../../assets/images/02-git/05-mirror-group.jpg)

Kemudian pilih **All mirrors**.

![All Mirrors](../../assets/images/02-git/06-all-mirrors.jpg)

Langkah ini membantu mengurangi kemungkinan package tidak ditemukan karena mirror belum sinkron.

---

### Step 2 — Update Package Index

Perbarui daftar package.

```bash
pkg update
```

---

### Step 3 — Install Git Tools

Instal Git, GitHub CLI, dan Lazygit.

```bash
pkg install git gh lazygit -y
```

---

### Step 4 — Configure Git Identity

Konfigurasikan identitas Git.

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

---

### Step 5 — Verify Git Identity

Pastikan konfigurasi berhasil.

```bash
git config --global --list
```

---

### Step 6 — Authenticate with GitHub

Mulai proses autentikasi.

```bash
gh auth login
```

Pilih:

- GitHub.com
- HTTPS
- Yes
- Login with a web browser

Browser akan terbuka secara otomatis.

![Browser Login](../../assets/images/02-git/07-browser-login.jpg)

Klik **Continue**.

---

### Step 7 — Enter Verification Code

Masukkan kode yang ditampilkan pada terminal Termux.

> **Note**
>
> Gunakan kode yang ditampilkan pada terminal, bukan kode OTP dari email atau SMS.

![Device Code](../../assets/images/02-git/08-device-code.jpg)

---

### Step 8 — Authorize GitHub CLI

Klik **Authorize GitHub CLI** untuk memberikan izin akses.

![Authorize GitHub CLI](../../assets/images/02-git/09-authorize-github-cli.jpg)

---

### Step 9 — Login Completed

Setelah proses selesai, browser akan menampilkan halaman konfirmasi bahwa autentikasi berhasil.

![Login Success](../../assets/images/02-git/10-login-success.jpg)

Kembali ke aplikasi Termux.

---

## Verification

### Expected Result

Setelah seluruh langkah selesai:

- Git berhasil terpasang.
- GitHub CLI berhasil terpasang.
- Lazygit berhasil terpasang.
- Identitas Git telah dikonfigurasi.
- Akun GitHub berhasil terhubung.

Periksa versi aplikasi.

```bash
git --version
gh --version
lazygit --version
```

Periksa identitas Git.

```bash
git config --global --list
```

Periksa status autentikasi GitHub.

```bash
gh auth status
```

Output yang diharapkan menunjukkan bahwa akun GitHub telah berhasil terhubung.

![Authenticated](../../assets/images/02-git/11-authenticated.jpg)

Jalankan Lazygit.

```bash
lazygit
```

Pastikan antarmuka Lazygit berhasil ditampilkan.

---

## Troubleshooting

### Package Tidak Ditemukan

Jika proses instalasi gagal karena package tidak ditemukan atau muncul error **404 Not Found**, jalankan kembali:

```bash
termux-change-repo
```

Pilih:

- Mirror group
- All mirrors

Kemudian ulangi:

```bash
pkg update
pkg install git gh lazygit -y
```

---

### Browser Tidak Terbuka

Jika browser tidak terbuka secara otomatis, buka secara manual:

```text
https://github.com/login/device
```

Kemudian masukkan kode yang ditampilkan pada terminal.

---

### Authentication Credentials Saved in Plain Text

Pada Termux, GitHub CLI menyimpan token autentikasi pada:

```text
~/.config/gh/hosts.yml
```

Hal ini merupakan perilaku normal karena Termux tidak menyediakan credential manager bawaan seperti pada Windows, macOS, atau Linux Desktop.

Jangan membagikan file tersebut kepada siapa pun.

---

## Next Step

Lanjutkan ke panduan berikutnya.

**[03. Node.js](03-nodejs.md)**
