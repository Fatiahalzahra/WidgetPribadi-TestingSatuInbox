# Tectona Test — Widget Harness

Folder ini sekarang **hanya punya satu halaman uji**: `tectonatest.html`.
Alurnya sama dengan `widgettest-two.vercel.app/index2.html` (login mock → dashboard → Command FAB → chat seller/buyer → push session → webhook), tetapi dipakai untuk **domain uji yang berbeda**.

**Isi folder**

| File | Fungsi |
|---|---|
| `tectonatest.html` | Halaman uji (alur & fitur sama dengan `index2.html`) |
| `serve-widget-pribadi.bat` | Server lokal port **8900** |
| `CARA-PAKAI.md` | Dokumen ini |

---

## Jalankan

```powershell
cd C:\TaskQA-main\Testingwidget\Widget-pribadi
python -m http.server 8900
# buka http://localhost:8900/tectonatest.html
```

Jangan buka lewat `file://` — widget butuh origin HTTP nyata.

**Deploy ke domain tectona:** upload `tectonatest.html` ke project Vercel `tectona-test` (boleh rename jadi `index.html` atau tetap `tectonatest.html`). Yang menentukan topik bukan nama file, tetapi **hostname tempat halaman dibuka**.

---

## Kenapa domainnya berbeda penting

Widget mengirim `origin` halaman ke iframe:

```
/livechat/home?license=…&origin=https://<hostname-halaman-ini>
```

Lalu widget menampilkan topik yang `allowedDomains`-nya cocok dengan origin tersebut.

| Tempat halaman dibuka | Topik yang muncul |
|---|---|
| `tectona-test.vercel.app` | Topik akun yang domainnya memuat hostname itu (mis. akun **Tectona grandis**) |
| `widgettest-two.vercel.app` | Topik akun yang domainnya memuat domain itu (mis. **cat lovers**) |
| `localhost:8900` | Topik akun yang domainnya memuat `localhost` **atau** yang domainnya kosong (fail-open) |

Halaman menampilkan origin aktif di dua tempat: badge di halaman login dan chip `origin:` di dashboard — supaya tidak salah mengira sedang menguji domain yang mana.

---

## Alur pemakaian

1. Buka halaman → pilih **License** (default `chicken tester dev v2`, base URL `dev-v2-widget.satuinbox.com`).
2. Login dengan user mock (password `asdqwe12`), contoh: `pomade`, `gatzby`, `janesmith`.
3. Dashboard menampilkan **User Information**, **Command FAB** (SET/REMOVE/HIDE/SHOW/DESTROY/TOGGLE ON/TOGGLE OFF), **Chat to Seller**, **Chat to Buyer**, **Push Session Seller**, dan tab **Webhook Setup**.
4. Klik ikon widget di kanan bawah → **Chat Now** → **Create New Message** → pilih topik → isi form → Submit.
5. Verifikasi di inbox: akun (`accountChannel.name`) + topik (`metadata.topic`) harus sesuai dengan topik yang dipilih.

---

## Menyiapkan domain tectona

1. Di Satuinbox: **Pengaturan → Saluran → Widget → Akun Widget → Edit** akun tujuan (mis. *Tectona grandis*).
2. Pada topik yang akan dipakai, isi **Domain yang Diizinkan** = `tectona-test.vercel.app` (tanpa `https://`, tanpa path, port diabaikan).
3. Simpan. Buka `tectonatest.html` di domain tersebut → topik itu muncul; topik akun lain yang domainnya beda tidak muncul.
4. Kalau ingin menguji lokal juga, tambahkan `localhost` pada topik yang sama (satu topik boleh banyak domain).

---

## Catatan & troubleshooting

| Gejala | Penyebab / solusi |
|---|---|
| Topik tidak muncul di tectona-test | domain belum didaftarkan pada topik, atau akun/topik berstatus `inactive` |
| Topik muncul padahal beda domain | topik akun lain tidak punya domain (kosong = tampil di semua situs) |
| `Unable to load topics` / daftar kosong padahal akun aktif | sesi widget kedaluwarsa (403). Incognito baru atau hapus site data `dev-v2-widget.satuinbox.com` |
| Panel widget tidak terlihat walau launcher diklik | kondisi host widget (terjadi juga pada `index2.html` asli). Muat ulang halaman |
| Login mock gagal | user harus dari daftar `dataUser()` di file, password `asdqwe12` |

Aturan yang tetap berlaku: satu topik hanya milik satu akun channel, satu topik boleh dipakai banyak domain, dan maksimum 15 topik per akun.
