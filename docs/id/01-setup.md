# Setup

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

Panduan ini menjelaskan cara menyiapkan Termux sebagai lingkungan pengembangan modern di Android.

Setelah menyelesaikan panduan ini, Anda akan memiliki:

- Termux versi terbaru.
- Seluruh package telah diperbarui.
- Akses ke penyimpanan perangkat.
- JetBrains Mono Nerd Font.
- Lingkungan pengembangan yang siap digunakan untuk panduan selanjutnya.

---

## Requirements

Sebelum memulai, pastikan Anda memiliki:

- Perangkat Android.
- Koneksi internet yang stabil.
- Ruang penyimpanan yang cukup.

---

## Quick Setup

Direkomendasikan bagi pengguna yang ingin menyelesaikan proses instalasi secepat mungkin.

### Update Packages

```bash
./scripts/01-update.sh
```

### Install Font

```bash
./scripts/02-font.sh
```

Restart aplikasi Termux setelah proses selesai agar perubahan font diterapkan.

---

## Manual Installation

### Step 1 — Install Termux

Unduh Termux sesuai arsitektur perangkat Anda.

> **Recommendation**
>
> Sebagian besar perangkat Android modern menggunakan arsitektur **arm64-v8a**.
> Jika Anda tidak yakin menggunakan arsitektur apa, pilih versi **arm64-v8a (Recommended)**.

| Architecture | Download |
| ------------ | -------- |
| arm64-v8a (Recommended) | [Download APK](https://github.com/termux/termux-app/releases/download/v0.118.3/termux-app_v0.118.3+github-debug_arm64-v8a.apk) |
| armeabi-v7a | [Download APK](https://github.com/termux/termux-app/releases/download/v0.118.3/termux-app_v0.118.3+github-debug_armeabi-v7a.apk) |
| Universal | [Download APK](https://github.com/termux/termux-app/releases/download/v0.118.3/termux-app_v0.118.3+github-debug_universal.apk) |

Setelah proses unduhan selesai, instal APK seperti aplikasi Android pada umumnya, kemudian buka aplikasi Termux.

---

### Step 2 — Notification Permission

Saat pertama kali dibuka, Android akan meminta izin notifikasi.

Pilih **Allow**.

![Notification Permission](../../assets/images/01-setup/01-notification.jpg)

---

### Step 3 — First Launch

Setelah izin diberikan, Termux akan menampilkan terminal bawaan.

![First Launch](../../assets/images/01-setup/02-first-launch.jpg)

---

### Step 4 — Update Packages

Perbarui seluruh package.

```bash
DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" update -y && \
DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" upgrade -y
```

Tunggu hingga proses selesai.

---

### Step 5 — Grant Storage Permission

Berikan izin akses ke penyimpanan perangkat.

```bash
termux-setup-storage
```

Android akan meminta izin akses penyimpanan.

Pilih **Allow**.

![Storage Permission](../../assets/images/01-setup/03-storage-permission.jpg)

---

### Step 6 — Install JetBrains Mono Nerd Font

Buat direktori konfigurasi.

```bash
mkdir -p ~/.termux
```

Salin font.

```bash
cp assets/fonts/JetBrainsMonoNerdFont-Regular.ttf ~/.termux/font.ttf
```

Tutup aplikasi Termux.

```bash
exit
```

Kemudian buka kembali aplikasi Termux.

---

## Verification

### Expected Result

Setelah seluruh langkah selesai:

- Font berubah menjadi **JetBrains Mono Nerd Font**.
- Penyimpanan perangkat dapat diakses.
- Tidak terdapat error saat menjalankan command.
- Termux siap digunakan untuk dokumentasi berikutnya.

Pastikan tampilan terminal telah berubah.

![Setup Complete](../../assets/images/01-setup/04-ready.jpg)

Periksa konfigurasi font.

```bash
ls -la ~/.termux
```

Output yang diharapkan:

```text
font.ttf
termux.properties
```

Periksa jenis file font.

```bash
file ~/.termux/font.ttf
```

Output yang diharapkan:

```text
TrueType Font data
```

---

## Troubleshooting

### Font Tidak Berubah

Pastikan file berada di lokasi berikut.

```text
~/.termux/font.ttf
```

Kemudian jalankan:

```bash
exit
```

Lalu buka kembali aplikasi Termux.

---

### Storage Permission Tidak Muncul

Jalankan kembali:

```bash
termux-setup-storage
```

Kemudian pilih **Allow** saat Android meminta izin.

---

### Update Meminta Konfirmasi

Gunakan perintah berikut.

```bash
DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" update -y && \
DEBIAN_FRONTEND=noninteractive \
apt -o Dpkg::Options::="--force-confold" upgrade -y
```

---

## Next Step

Lanjutkan ke panduan berikutnya.

**[02. Git](02-git.md)**
