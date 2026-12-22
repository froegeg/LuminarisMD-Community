<p align="center"><img src="assets/readme/header.svg" width="100%" alt="LuminarisMD" /></p>

<div align="center">
  <img src="assets/banner.png" alt="LuminarisMD Community — bot WhatsApp siap pakai" width="100%" />
</div>

<p align="center">
  <strong>Community Edition — paket rilis siap pakai untuk bot WhatsApp LuminarisMD.</strong><br />
  Pasang, atur, tautkan perangkat, dan jalankan.
</p>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=16&duration=2200&pause=900&color=F5B800&center=true&vCenter=true&width=620&height=34&lines=Bot+WhatsApp+%C2%B7+paket+rilis+siap+pakai;Pasang+dependensi+%C2%B7+atur+config.js+%C2%B7+pairing;Penjaga+sesi+%C2%B7+langsung+jalan" alt="Bot WhatsApp, paket rilis siap pakai; pasang dependensi, atur config.js, pairing; penjaga sesi, langsung jalan" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/edition-Community-F5B800?style=for-the-badge" alt="Community Edition" />
  <a href="https://github.com/froegeg/LuminarisMD-Community"><img src="https://img.shields.io/badge/version-2.2.6-F5B800?style=for-the-badge" alt="Versi 2.2.6" /></a>
  <a href="https://nodejs.org"><img src="https://img.shields.io/badge/Node.js-%E2%89%A522.13-F5B800?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js 22.13 atau lebih baru" /></a>
  <a href="https://bun.sh"><img src="https://img.shields.io/badge/Bun-ready-F5B800?style=for-the-badge&logo=bun&logoColor=black" alt="Siap Bun" /></a>
  <img src="https://img.shields.io/badge/WhatsApp-Linked%20Device-F5B800?style=for-the-badge&logo=whatsapp&logoColor=white" alt="WhatsApp Linked Device" />
</p>

<p align="center">
  <a href="#kebutuhan">Kebutuhan</a> &nbsp;|&nbsp;
  <a href="#quick-start">Quick Start</a> &nbsp;|&nbsp;
  <a href="#instalasi-manual">Instalasi Manual</a> &nbsp;|&nbsp;
  <a href="#sorotan">Sorotan</a> &nbsp;|&nbsp;
  <a href="#konfigurasi">Konfigurasi</a> &nbsp;|&nbsp;
  <a href="#perintah">Perintah</a> &nbsp;|&nbsp;
  <a href="#sesi--data">Sesi & data</a> &nbsp;|&nbsp;
  <a href="#pemecahan-masalah">Pemecahan masalah</a> &nbsp;|&nbsp;
  <a href="#keamanan-dan-privasi">Keamanan</a>
</p>

> [!NOTE]
> **LuminarisMD Community** adalah paket rilis siap pakai untuk bot WhatsApp LuminarisMD. Cukup pasang dependensi, isi konfigurasi, tautkan WhatsApp, lalu bot siap digunakan.

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Kebutuhan

| Kebutuhan | Catatan |
| :--- | :--- |
| **Node.js `>=22.13.0`** | Runtime utama. |
| **npm** | Atau Bun untuk install dan menjalankan bot. |
| **Git** | Diperlukan saat instalasi karena sebagian dependensi diambil dari repositori Git. |
| **ffmpeg + ffprobe** | Dibutuhkan untuk konversi audio/video dan speech-to-text. Konversi gambar dan pembuatan PDF memakai `sharp`. |
| **Akun WhatsApp** | Sangat disarankan memakai nomor khusus. Bot berjalan sebagai perangkat tertaut. |
| **Build tools** | Hanya perlu jika binary `sharp`/`canvas` prebuilt tidak tersedia. `canvas` juga mungkin membutuhkan library sistem seperti Cairo, Pango, JPEG, dan GIF. |

Install ffmpeg dengan package manager platformmu:

```bash
# Debian / Ubuntu
sudo apt install ffmpeg

# Arch / Artix
sudo pacman -S ffmpeg

# macOS
brew install ffmpeg

# Windows (winget)
winget install Gyan.FFmpeg
```

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Quick Start

### Otomatis Install

Linux, macOS, WSL, dan Termux — satu perintah, lalu shell otomatis masuk ke `~/LuminarisMD`:

```bash
curl -LsSf https://raw.githubusercontent.com/froegeg/LuminarisMD-Community/main/install.sh | sh && cd ~/LuminarisMD
```

Installer memeriksa prasyarat dan Node.js, menyiapkan folder tujuan, mengunduh paket rilis terbaru (`LuminarisMD.zip`), mengekstraknya, lalu memasang dependensi. Setelah selesai, lanjut ke [Konfigurasi](#konfigurasi).

<p align="center">
  <a href="https://github.com/froegeg/LuminarisMD-Community/releases/latest/download/LuminarisMD.zip">
    <img src="https://img.shields.io/badge/Download-LuminarisMD.zip-F5B800?style=for-the-badge&logo=github&logoColor=white" alt="Download LuminarisMD" />
  </a>
</p>

<details>
<summary><b>Opsi installer & update</b> — klik untuk membuka</summary>

Di Termux, paket sistem (`nodejs-lts`, `unzip`, `libvips`, `python`, `git`, `build-essential`, `pkg-config`, `ffmpeg`) ikut dipasang otomatis, dan paket yang sudah ada di-upgrade agar libc++ tetap cocok dengan Node.js. Installer menampilkan progress bar, langkah bernomor, warna, dan ringkasan akhir; semua langkah juga disimpan ke `~/luminaris.install.log`.

| Env | Default | Fungsi |
| :--- | :--- | :--- |
| `LUMINARIS_DIR` | `~/LuminarisMD` | Folder tujuan instalasi. |
| `LUMINARIS_LOG` | `~/luminaris.install.log` | Lokasi log instalasi. |
| `LUMINARIS_VERSION` | `v2.2.6` | Versi yang ditampilkan di header. |
| `LUMINARIS_ZIP_URL` | rilis GitHub | URL paket alternatif (mis. mirror internal). |
| `LUMINARIS_ZIP_SHA256` | dari GitHub API | Checksum SHA-256 untuk paket alternatif. |
| `LUMINARIS_SKIP_DEPS` | `0` | `1` = lewati instalasi paket sistem (Termux). |
| `LUMINARIS_SKIP_INSTALL` | `0` | `1` = lewati `npm install`. |
| `LUMINARIS_OPEN_SHELL` | `0` | `1` = buka shell baru di folder instalasi setelah selesai (butuh terminal). |

Jika `release-assets.githubusercontent.com` diblokir, installer otomatis mencoba mirror `gh-proxy.com` dan `ghfast.top`. Checksum dari GitHub API tetap diverifikasi setelah unduhan.

Contoh memasang ke folder lain:

```bash
export LUMINARIS_DIR="$HOME/LuminarisMD-custom"
curl -LsSf https://raw.githubusercontent.com/froegeg/LuminarisMD-Community/main/install.sh | sh && cd "$LUMINARIS_DIR"
```

**Update instalasi yang sudah ada:** jalankan perintah installer yang sama. Jika folder tujuan sudah ada dan tidak kosong, installer memindahkan folder lama ke `<folder>.backup-<timestamp>`, mengekstrak rilis terbaru, lalu memulihkan `config.js`, `.env`, `session/`, `data/`, dan `logs/`. Jika `config.js` lama berbeda dari default rilis baru, default baru disimpan sebagai `config.new.js`. `node_modules` dan `package.json` mengikuti rilis baru.

> Hentikan bot sebelum update. Backup menyimpan `session/` — perlakukan seperti password dan hapus setelah bot berjalan normal.

</details>

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Instalasi Manual

> [!WARNING]
> **Bukan bagian dari Otomatis Install.** Langkah 1–5 di bawah ini hanya untuk instalasi manual. Jika kamu sudah memakai perintah `curl` di atas, langsung lanjut ke [Konfigurasi](#konfigurasi).

### 1. Siapkan paket

Salin atau ekstrak folder rilis ke lokasi tujuan, lalu masuk ke foldernya:

```bash
cd <folder-rilis>
```

### 2. Install

```bash
npm install
```

> npm 12+ memblokir dependency git (`EALLOWGIT`) dan lifecycle script secara default. Paket ini memakai dependency dari GitHub dan butuh build `canvas`/`esbuild`/`sharp`, jadi gunakan `npm install --allow-git=root --dangerously-allow-all-scripts`.

Atau, jika lebih suka Bun:

```bash
bun install
```

### 3. Konfigurasi

Buka `config.js` dan isi setidaknya nomor bot dan nomor owner:

```js
// Cuplikan — biarkan bagian lain dari file tetap utuh.
export default {
  botNumber: '628123456789',     // hanya digit: kode negara + nomor, tanpa + atau spasi
  ownerNumber: '628987654321',   // mendapat role 0 (owner) saat boot pertama
  botName: 'LuminarisMD',

  prefixes: ['!', '.'],
  pairingMode: 'code',           // code | qr | both | ask
  pairingCode: 'LUMINARS',       // opsional, kode kustom 8 karakter
}
```

> Pengaturan lain (banner, energi harian, mode menu, dll.) juga tersedia di `config.js`.

### 4. Jalankan

Dengan Node.js:

```bash
npm start
```

Atau dengan Bun:

```bash
bun start
```

### 5. Pairing perangkat

`pairingMode` yang dipilih menentukan langkah berikutnya:

| Mode | Alur |
| :--- | :--- |
| `code` | Bot meminta kode pairing 8 karakter. Masukkan kode di WhatsApp. |
| `qr` | Kode QR dicetak di terminal. Pindai dari WhatsApp. |
| `both` | Kode pairing dulu, QR sebagai fallback jika kode ditolak. |
| `ask` | Terminal menanyakan metode yang ingin dipakai saat pertama kali dijalankan. |

Untuk login dengan kode pairing:

1. Jalankan bot.
2. Tunggu kode pairing muncul di terminal.
3. Buka **WhatsApp → Settings → Linked devices → Link a device → Link with phone number**.
4. Masukkan kode yang ditampilkan bot.
5. Disconnect `515 restartRequired` tepat setelah pairing adalah **normal**; bot akan reconnect otomatis.

Setelah terhubung, kamu akan melihat:

<p align="center"><img src="assets/readme/terminal.svg" width="560" alt="⟡ READY ⟡ LuminarisMD is up. Everything is where it should be." /></p>

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Sorotan

<table>
<tr>
<td width="50%" valign="top"><b>Siap pakai</b><br>Paket rilis bisa langsung dijalankan tanpa langkah pengembangan tambahan.</td>
<td width="50%" valign="top"><b>Fitur lengkap</b><br>Downloader, konverter, stiker, PDF, TTS/STT, screenshot, gambar AI, dan utilitas link.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Menu interaktif</b><br>Menu kategori, halaman HTML, tombol native-flow, reaction, mention, dan balasan media.</td>
<td width="50%" valign="top"><b>Kontrol owner-first</b><br>Role, ban, premium, mode maintenance, pengaturan runtime, backup, serta restart/shutdown yang graceful.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Penjaga sesi</b><br>Kredensial <b>tidak pernah dihapus otomatis</b>. Kegagalan memicu alert ke owner dan cooldown; jika sesi ditolak, lakukan pairing ulang dari WhatsApp.</td>
<td width="50%" valign="top"><b>UI WhatsApp yang rapi</b><br>Banner menu, view-once greeting, tombol native-flow, reaction, mention, dan balasan media.</td>
</tr>
<tr>
<td width="50%" valign="top"><b>Energi harian</b><br>Batas per pengguna untuk fitur berat, dengan multiplier premium dan reset harian otomatis.</td>
<td width="50%" valign="top"><b>Leveling ramah privasi</b><br>XP global, rank, dan leaderboard tanpa menampilkan nomor telepon di output.</td>
</tr>
</table>

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Konfigurasi

Konfigurasi statis berada di `config.js`. State dinamis — role, flag premium, pengaturan grup, dan pemakaian harian — berada di SQLite pada `data/bot.db`.

| Key | Default | Fungsi |
| :--- | :--- | :--- |
| `botNumber` | kosong | Nomor WhatsApp untuk login kode pairing. Hanya digit. |
| `ownerNumber` | diatur di paket | JID owner yang di-seed sebagai role 0 dan tujuan alert sesi/error. |
| `botName`, `version`, `author` | `LuminarisMD`, `2.2.6` | Identitas yang tampil di menu, kartu info, dan log. |
| `prefixes` | `['!', '.']` | Prefix perintah. Keduanya aktif bersamaan. |
| `pairingMode` | `'code'` | `code`, `qr`, `both`, atau `ask`. |
| `pairingCode` | `'LUMINARS'` | Kode 8 karakter yang diinginkan. Server bisa menolaknya; kode acak dipakai sebagai fallback. |
| `bannerImage`, `bannerUrl` | `assets/banner.png` | Artwork untuk kartu welcome dan thumbnail link preview. Gunakan `bannerUrl` untuk gambar remote. |
| `menu.font` | `'smallCaps'` | `plain`, `bold`, `sansBold`, `italic`, `boldItalic`, `mono`, atau `smallCaps`. Dipakai untuk heading dan kotak kategori `!menu`. |
| `menu.pageSize` | `12` | Jumlah perintah per halaman `!menucat`. |
| `dailyEnergy` | `30`, premium ×2 | Energi untuk fitur berat. Set `max: 0` untuk menonaktifkan batas. |
| `ai` | nonaktif | Chat AI OpenAI-compatible: `enabled`, `apiKey`, `baseUrl`, `model`, `systemPrompt`. API key hanya diisi di `config.js`. |
| `rpgWeb` | aktif, port `8787` | Server web RPG bawaan: `enabled`, `host`, `port`, dan `publicUrl` untuk link `.rpgweb`. Login nomor WhatsApp + kode 6 digit dari bot. |
| `sessionDir`, `dbPath` | `./session`, `./data/bot.db` | Penyimpanan autentikasi dan database. |
| `logLevel` | `'default'` | `silent`, `default`, `debug`, atau `verbose`. |
| `reconnect*` | 10s / 60s / 2s | Backoff reconnect untuk kegagalan jaringan biasa. |
| `session*` | lihat config | Ambang alert owner, cooldown, dan perilaku penjaga sesi. |

> **Akses owner:** nomor di `ownerNumber` di-seed sebagai role 0 saat boot pertama. Tambah owner lain dengan `!addowner`, atau atur role dengan `!role`.

### Statis vs. dinamis

- **`config.js`** — dibaca saat boot. Mengeditnya memicu auto-restart yang aman.
- **SQLite (`data/bot.db`)** — dipakai untuk state runtime: user, role, premium, ban, pengaturan grup, XP, dan counter energi.
- **`session/`** — kredensial WhatsApp dan Signal key. Setara dengan password: jangan pernah dibagikan.
- **`logs/`** — log runtime, berguna untuk debug pairing dan masalah reconnect.

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Perintah

Prefix default adalah `!` dan `.`. Contoh di bawah memakai `!`.

Menu utama adalah pintu masuk yang paling ramah:

```text
!menu                  List kategori + info bot + status user + semua fitur
!menucat               Indeks kategori
!menucat <kategori>    Buka halaman kategori
!menucat <kategori> 2  Halaman berikutnya
!menuall               Daftar semua perintah sebagai teks
!menuhtml              Menu HTML: dashboard, kategori, ketuk perintah untuk salin
!report                Cara melaporkan bug
```

### Level akses

| Label | Arti |
| :--- | :--- |
| **all** | Semua pengguna. |
| **premium** | Pengguna premium dan owner. |
| **admin** | Admin grup atau owner bot. Bot harus bisa melakukan aksinya. |
| **owner** | Owner bot (role 0). |

Nama alias ditulis tanpa prefix; secara default semuanya menerima `!` atau `.`.

**Perilaku bawaan:** DM pertama menerima satu view-once card berisi banner dan sapaan; tombol laporan bug muncul bila owner valid. Kartu kontak owner bisa dibuka kapan saja lewat `!owner`.

<details>
<summary><b>Referensi perintah lengkap</b> — klik untuk membuka</summary>

### Utama

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!menu` | `help`, `h`, `commands`, `start` | List kategori, info bot, status user, dan semua perintah di balik read more. | all |
| `!menucat` | `kategori`, `category`, `categories`, `cat` | Indeks kategori dan halaman perintah per kategori. | all |
| `!menuall` | `allmenu`, `allcommands`, `semua` | Daftar semua perintah sebagai teks. | all |
| `!menuhtml` | `htmlmenu`, `webmenu` | Menu sebagai halaman HTML: dashboard ringkas berisi statistik dan tombol kategori, tiap kategori punya halamannya sendiri, dan tiap perintah bisa disalin dengan satu ketukan. Fallback ke menu teks kalau gagal. | all |
| `!report` | `bug`, `laporkan`, `lapor` | Cara melaporkan bug dan tautan owner. | all |
| `!ping` | `p` | Cek latency dan status alive. | all |
| `!energy` | `limit`, `lim`, `kuota` | Sisa energi harian dan informasi reset. | all |
| `!info` | `botinfo`, `botstatus` | Identitas bot, uptime, mode, dan daftar topik info. | all |
| `!rules` | `aturan` | Aturan penggunaan bot. | all |
| `!stats` | `statistik` | Statistik user, grup, dan database. | all |
| `!runtime` | `proses` | Detail proses, memory, dan platform. | all |
| `!donasi` | `donate`, `donation` | Info donasi. | all |
| `!benefitpremium` | `premiumbenefit` | Benefit pengguna premium. | all |
| `!benefitowner` | `ownerbenefit` | Benefit owner. | all |
| `!owner` | `ownerinfo`, `froegeg` | Kartu kontak owner. | all |

### Pengaturan bot

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!bot` | `setbot` | Ubah foto profil, teks about, dan nama tampilan bot. | owner |
| `!settings` | `config` | Lihat atau ubah pengaturan runtime bot. | owner |
| `!mode` | `botmode` | Berganti antara mode `public` dan `self`. | owner |
| `!maintenance` | `maintain`, `mt` | Mode maintenance global; hanya owner yang masih bisa memakai bot. | owner |
| `!modules` | `module`, `enable`, `disable` | Daftar, periksa, aktifkan, atau nonaktifkan fitur saat runtime. | owner |
| `!botprivacy` | `privasi`, `botpriv` | Lihat atau ubah pengaturan privasi WhatsApp untuk akun bot. | owner |

### Pengunduh

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!aio` | `allinone`, `alldl`, `downloadall` | Downloader media all-in-one untuk platform yang didukung. | all |
| `!instagram` | `ig`, `igdl`, `igstory`, `igreel` | Unduh post, reel, dan story Instagram. | all |
| `!tiktok` | `tt`, `ttdl`, `tikdl` | Unduh video dan post gambar TikTok. | all |
| `!youtube` | `yt`, `ytdl`, `ytvideo`, `ytaudio`, `ytmp3`, `yta`, `ytsearch`, `yts`, `ytchannel`, `channel`, `channelinfo`, `chinfo`, `ytch`, `channelid` | Unduh video/audio, cari, atau periksa channel YouTube. | all |
| `!facebook` | `fb`, `fbdl` | Unduh video Facebook dari reel dan post. | all |
| `!twitter` | `x`, `twit`, `tw` | Unduh video atau gambar dari X/Twitter. | all |
| `!terabox` | `tb`, `tera` | Unduh file dari TeraBox. | all |
| `!pinterest` | `pin`, `pint` | Cari gambar dan video di Pinterest. | all |
| `!savefrom` | `sf`, `sfdownload`, `savefromnet` | Unduh video dari banyak platform melalui SaveFrom.net. | all |
| `!sfile` | `sfiledl`, `sfiledownload` | Unduh file dari SFile.mobi / SFile.co. | all |
| `!githubdl` | `gitdl`, `gitclone`, `repodownload` | Unduh repository GitHub sebagai ZIP. | all |
| `!spotify` | `sp`, `searchsp` | Cari lagu di Spotify. | all |
| `!spotifydl` | `spdl`, `musik` | Unduh track dari URL Spotify. | all |
| `!pixiv` | `pixivdl`, `pixivsearch`, `pixivart` | Cari dan unduh artwork Pixiv. | all |
| `!stickerly` | `stickersearch`, `stsearch`, `stickpack` | Cari dan unduh paket stiker dari Sticker.ly. | all |
| `!mangadex` | `comix`, `manga` | Cari manga dan lihat detail dari MangaDex. | all |
| `!webtoon` | `webtoons`, `wt` | Cari Webtoon atau periksa URL Webtoons. | all |
| `!animexin` | `anime`, `ax` | Cari anime atau lihat detail episode dari AnimeXin. | all |
| `!amfinder` | `amfind`, `ttsearch`, `tiktokfind`, `ampreset` | Cari dan unduh preset Alight Motion dari video TikTok. | all |
| `!instagramstalk` | `igstalk`, `stalkig` | Periksa profil Instagram dan story yang aktif. | all |
| `!tiktokstalk` | `ttstalk`, `stalktt` | Periksa profil dan statistik TikTok. | all |

### Konverter

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!convert` | `converter`, `conv`, `cv` | Konversi gambar, audio, dan video antarformat. | all |
| `!sticker` | `stiker`, `s`, `toimg`, `stickerto`, `colongsticker`, `colong`, `stickermeme`, `smeme` | Buat stiker, ubah stiker kembali ke media, edit metadata, dan buat meme stiker. | all |
| `!brat` | `brattext` | Buat stiker brat statis dari teks. | all |
| `!bratvideo` | `bratvid` | Buat stiker brat animasi (teks muncul bertahap) tanpa API eksternal. | all |
| `!topdf` | `img2pdf`, `imagepdf`, `gambartopdf` | Gabungkan gambar menjadi satu PDF dengan sesi tambah/hapus/daftar/konfirmasi. | all |

### Manajemen grup

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!welcome` | `goodbye`, `leave` | Pesan welcome/goodbye dengan banner otomatis (fallback teks). Goodbye nonaktif secara bawaan. | admin |
| `!promote` | `up` | Promosikan anggota menjadi admin grup. | admin |
| `!demote` | `down` | Turunkan admin grup. | admin |
| `!kick` | `tendang`, `remove` | Keluarkan anggota dari grup (banner BANNED). | admin |
| `!add` | `tambah` | Tambahkan nomor ke grup. | admin |
| `!linkgc` | `linkgrup`, `getlink`, `gclink` | Kartu link undangan grup dengan tombol gabung (CTA URL) dan salin tautan (CTA copy). | admin |
| `!delete` | `del`, `hapus` | Hapus pesan yang dibalas. | admin |
| `!warn` | `warning`, `peringatan` | Beri warning (3x = kick), lihat daftar dengan `list`, reset satu anggota atau `resetall`. | admin |
| `!groupinfo` | `infogroup`, `gcinfo`, `infogc` | Kartu info grup: banner, nama asli, deskripsi small caps, detail anggota dan fitur. | all |
| `!admin` | `admins` | Daftar admin grup. | all |
| `!open` | `close`, `opengc`, `closegc`, `buka`, `tutup` | Buka atau tutup grup untuk anggota. Dari chat pribadi, owner memilih grup lewat daftar. | admin / owner |
| `!tagall` | `everyone`, `hidetag`, `tagall2` | Mention semua anggota grup. | admin |
| `!antilink` | `antilinkgc`, `algc` | Atur anti link WhatsApp/semua link dengan mode `delete`, `warn`, atau `kick`, plus whitelist domain. | admin |
| `!autoreply` | `autorespon`, `autobalas` | Auto-reply per grup: `on`, `off`, `add <pemicu> \| <balasan>`, `remove`, `list`, `reset`. Pemicu dicocokkan persis; placeholder `{user}` dan `{group}`. | admin |
| `!blacklist` | `wordfilter`, `badword` | Atur kata terlarang; pesan dihapus dan masuk sistem warning. | admin |
| `!antispam` | `antispamgc`, `spamguard` | Deteksi flood, pesan berulang, dan mention berlebihan. | admin |
| `!report` | `lapor`, `laporkan` | Laporkan pesan atau anggota ke admin grup. | all |
| `!rulesgrup` | `rulesgc`, `grouprules`, `aturangrup` | Aturan grup dengan data bawaan; admin bisa `set`, `add`, `del`, `edit`, dan `reset` (beberapa aturan dipisah `\|`). | all |
| `!absen` | `hadir`, `checkin` | Absen harian dengan streak dan total kehadiran. | all |
| `!topabsen` | `absenboard`, `rajinabsen` | Peringkat absen `harian`, `mingguan`, atau `semua`; admin bisa `reset`. | all |
| `!topaktif` | `aktifboard`, `palingaktif` | Peringkat anggota paling aktif; admin bisa `reset`. | all |
| `!poll` | `voting`, `vote` | Buat polling: `.poll Pertanyaan \| Opsi 1 \| Opsi 2`. | all |
| `!announce` | `pengumuman`, `umumkan` | Pengumuman gaya v4 (banner + offer sheet + tombol) tanpa readmore; tag admin dan mention semua anggota, di-pin kalau bot admin. | admin |
| `!antitoxic` | `antikasar` | Hapus pesan kasar dan kick setelah tiga warning. | admin |
| `!antibot` | `antibotguard` | Kick anggota yang mengirim kartu interaktif/bot setelah tiga warning. | admin |
| `!antidelete` | `antihapus` | Kirim ulang pesan grup yang dihapus oleh pengirimnya. | admin |

> `.rules` menampilkan aturan bot global; `.rulesgrup` khusus aturan grup. Semua auto-moderasi memakai sistem warning yang sama (3x = kick). Data absen dan aktivitas menyimpan rincian harian 30 hari terakhir, sementara total sepanjang masa tetap dihitung.

### Alat utilitas

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!ai` | `aichat`, `ask`, `tanyaai` | Chat AI OpenAI-compatible; jawab pertanyaan atau kutipan pesan. Isi `ai.enabled` dan `ai.apiKey` di `config.js`. | all |
| `!lyrics` | `lyric`, `lirik`, `liriklagu` | Cari lirik lagu melalui LRCLIB. Contoh: `!lyrics Keane Somewhere Only We Know`. | all |
| `!removebg` | `rmbg`, `nobg` | Hapus background gambar dengan AI; balas gambar atau kirim URL. | all |
| `!tts` | `say`, `speak` | Text-to-speech dengan Google TTS. Contoh: `!tts en Hello`. | all |
| `!transcribe` | `stt`, `vn`, `tovn` | Transkrip voice note atau file audio menjadi teks. | all |
| `!rvo` | `openvo`, `vv`, `vo`, `readviewonce` | Buka media pesan sekali lihat (view-once) yang dibalas. | all |
| `!ss` | `screenshot`, `capture` | Ambil screenshot dari URL website. | all |
| `!shorturl` | `spoome`, `url` | Pendekkan URL dengan spoo.me, opsional dengan alias kustom. | all |
| `!bypass` | `unlock`, `byp` | Bypass shortener dan locker seperti Linkvertise dan Sub2unlock. | all |
| `!jjcapcut` | `jjlist`, `jjsearch`, `jjrender`, `capcutjj` | Jelajahi dan render template CapCut. | all |
| `!pddikti` | `mhs`, `mahasiswa`, `dosen`, `pt`, `prodi` | Cari data pendidikan tinggi Indonesia (PDDIKTI). | all |
| `!animequote` | `quote`, `aq` | Kirim quote anime acak. | all |
| `!roblox` | `robloxstalk`, `rblx`, `robloxplayer` | Lihat profil publik pengguna Roblox: avatar, status, teman, follower, dan tanggal bergabung. | all |
| `!html` | `bot`, `dashboard`, `webapp` | Buka dashboard bot sebagai HTML mini app: Beranda, Menu, Profil, Musik, dan Info. Bisa langsung ke halaman, misalnya `!html menu` atau `!html profil`. | all |
| `!a2ui` | `a2uimenu` | Buka feature menu A2UI sebagai kartu interaktif. | all |
| `!htmlui` | `htmlapp`, `renderhtml` | Render dokumen HTML+CSS biasa sebagai mini app; tanpa argumen memakai demo. | all |
| `!play` | `music`, `lagu`, `putar` | Cari judul atau link YouTube, kirim kartu now playing, lalu putar audio MP3. | all |

### Alat owner

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!backup` | `dbbackup`, `savedb` | Buat snapshot database WAL-safe, daftar backup, atau checkpoint WAL dengan `savedb`. | owner |
| `!ban` | `unban`, `listban`, `banlist` | Ban atau unban pengguna, atau daftar pengguna yang di-ban. | owner |
| `!addowner` | `delowner`, `removeowner`, `listowner`, `listowners` | Tambah, hapus, atau daftar owner bot (role 0). | owner |
| `!role` | `setrole` | Atur role pengguna dari 0 sampai 10. | owner |
| `!premium` | `prem` | Toggle status premium untuk pengguna. | owner |
| `!restart` | `reboot`, `shutdown`, `poweroff` | Restart atau hentikan proses bot melalui lifecycle bridge yang graceful. | owner |

### Leveling dan game

| Perintah | Alias | Deskripsi | Akses |
| :--- | :--- | :--- | :--- |
| `!level` | `lvl`, `xp`, `rank`, `leaderboard`, `lb`, `top`, `topxp` | XP global, rank, dan leaderboard. | all |
| `!rpgweb` | `webrpg`, `webgame` | Buka game RPG di browser: login nomor WhatsApp + kode 6 digit dari bot, lalu progres tersinkron ke akun RPG bot. | all |
| `!mct` | `minecraft` | Game mining dan crafting terinspirasi Minecraft. | all |

</details>

> Daftar perintah lengkap mengikuti fitur yang aktif di paketmu — lihat langsung lewat `!menu` atau `!menuall` di bot.

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Sesi & data

| Lokasi | Isi |
| :--- | :--- |
| `config.js` | Pengaturan bot. |
| `session/` | Kredensial perangkat tertaut WhatsApp. **Sangat sensitif.** |
| `data/` | Data runtime (database, pengaturan dinamis, energi, dsb.). |
| `logs/` | Log runtime untuk pemecahan masalah. |

> [!WARNING]
> Perlakukan `session/` seperti password. Jangan menghapus folder ini secara manual kecuali kamu siap melakukan pairing ulang dari WhatsApp.

LuminarisMD memperlakukan folder sesi sebagai barang yang tidak tergantikan. Bot hanya mengelola **file lokal** dan tidak pernah menghapus kredensial secara otomatis.

Jika WhatsApp menolak sesi atau logout perangkat (`401 logged out`, `bad session`, atau perangkat di-unlink), langkah pemulihannya adalah **pairing ulang**:

1. Hentikan bot dan sisihkan folder `session/` secara manual bila perlu.
2. Jalankan kembali bot, lalu pilih pairing dengan kode atau QR sesuai `pairingMode`.
3. Buka **WhatsApp → Settings → Linked devices → Link a device** dan selesaikan proses pairing.
4. Entri perangkat lama tetap ada di WhatsApp; hapus manual dari **Settings → Linked devices** setelah pairing baru berhasil.

- **Tidak pernah dihapus otomatis** — `401`, `440`, atau kegagalan jaringan berulang tidak menghapus kredensial.
- **Alert owner** — setelah penolakan berulang, owner menerima alert WhatsApp berisi konteks.
- **Cooldown** — reconnect diperlambat untuk mencegah badai koneksi.
- **Pairing ulang hanya saat perlu** — jika sesi masih sehat dan hanya jaringan yang tidak stabil, biarkan bot reconnect. Jangan hapus `session/` sebagai langkah troubleshooting rutin.
- **Instance lock** — dua proses tidak bisa tanpa sengaja memakai sesi yang sama di satu mesin.

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Pemecahan masalah

| Gejala | Yang perlu dilakukan |
| :--- | :--- |
| **`401 logged out` / sesi ditolak** | Perangkat di-unlink atau server menolak sesi. Hentikan bot lalu lakukan **pairing ulang** (kode pairing atau QR) dari **WhatsApp → Settings → Linked devices**. Hapus entri perangkat lama secara manual bila perlu. |
| **`440 connection replaced`** | Proses atau mesin lain memakai sesi yang sama. Hentikan proses tersebut; jangan pernah menjalankan sesi yang sama di dua host. |
| **`515 restart required`** | Normal tepat setelah pairing berhasil. Bot reconnect dalam sekitar dua detik. |
| **Kode pairing tidak pernah muncul** | Pastikan `botNumber` hanya digit dan `pairingMode` adalah `code` atau `both`. Coba mode `ask` atau QR. Rotasi identitas perangkat mungkin butuh beberapa percobaan. |
| **`ffmpeg` tidak ditemukan** | Install ffmpeg beserta ffprobe. Konversi gambar dan pembuatan PDF tetap berjalan lewat `sharp`; konversi audio/video tidak. |
| **Install Sharp/canvas gagal** | Gunakan Node.js 22.13+, install build tools (`python3`, `make`, `g++`), hapus `node_modules`, lalu install ulang. |
| **Fitur tidak muncul di `!menu`** | Fitur mungkin sedang nonaktif atau disembunyikan. Cek `!menu` dan pengaturan owner. |
| **Alert owner tidak sampai** | Set `ownerNumber` di `config.js` ke nomor WhatsApp yang valid dan periksa log di `logs/` untuk memastikan alert diproses. |
| **Bot menyala tetapi tidak menjawab** | Cek prefix yang dipilih, `!mode` (self vs. public), mode maintenance, dan `logLevel`. Log di `logs/` menunjukkan detail pairing/reconnect. |

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Keamanan dan privasi

- **Perlakukan `session/` seperti password.** Siapa pun yang memegang file tersebut bisa jadi mampu mengendalikan akun yang tertaut.
- **Gunakan nomor khusus.** Ini client WhatsApp tidak resmi; pembatasan akun selalu mungkin terjadi.
- **Jangan bagikan** `session/`, `data/`, `.env`, `config.js` yang berisi data pribadi, atau log.
- **Jaga akses owner tetap ketat.** Role 0 bisa restart bot, mengelola owner, dan mengubah perilakunya.
- **Tinjau pengaturan energi.** `dailyEnergy` mencegah penyalahgunaan API.
- **Moderasi grup bukan batas keamanan.** Bot membutuhkan izin admin grup untuk kick, promote, demote, dan perubahan pengaturan.

> LuminarisMD tidak berafiliasi dengan WhatsApp atau Meta. WhatsApp adalah merek dagang Meta Platforms, Inc.

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Kredit

- **Pembuat:** [Froegeg](https://github.com/froegeg)
- **Artwork:** asset banner dan menu dipakai untuk branding personal. Asset tersebut tidak tercakup dalam lisensi apa pun di sini; ganti dengan milikmu sebelum mendistribusikan ulang atau mengomersialkan bot.
- **Badge:** [Shields.io](https://shields.io)

<p align="center"><img src="assets/readme/divider.svg" width="100%" alt="" /></p>

## Lisensi

LuminarisMD Community dilisensikan di bawah **MIT License + Commons Clause 1.0**. Kamu bebas menggunakan, menyalin, mengubah, dan menyebarkan paket ini, tetapi **tidak boleh menjual** paket ini atau produk/layanan yang nilainya berasal secara substansial dari paket ini. Lihat [LICENSE](LICENSE) untuk teks lengkap.

> Commons Clause bukan lisensi open-source menurut OSI.

<p align="center">
  <sub>Dibuat dengan hati-hati oleh Froegeg · Powered by @laminaris/baileys</sub>
</p>

<p align="center"><a href="#kebutuhan">⬆ Kembali ke atas</a></p>

<img src="assets/readme/wave.svg" width="100%" alt="" />
