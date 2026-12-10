# AMORÈ Business Management — v0.1
Aplikasi internal home bakery. HTML/CSS/JavaScript tanpa dependency. Versi awal untuk pengujian data fiktif.

## Cara mencoba gratis di Windows
1. Buka repository, pilih Code → Download ZIP.
2. Extract ZIP ke folder komputer.
3. Jika Python sudah terpasang, buka terminal di folder tersebut dan jalankan `python -m http.server 8000 --bind 127.0.0.1`.
4. Buka http://localhost:8000. Jangan buka server ke internet.
5. Isi HPP produk yang sebenarnya sebelum menguji laporan laba. Gunakan data fiktif dan buat backup JSON berkala.

## Fitur awal
Dashboard bulanan, pesanan multi-produk, DP/pelunasan kumulatif, tanggal/jam, alamat, To/From, catatan, status, import WhatsApp berbasis pola sederhana (tanggal wajib dikonfirmasi manual), riwayat pelanggan berdasarkan nomor telepon, agenda dan checklist, katalog 3 cheesecake, kalkulator HPP batch, stok manual, pengeluaran, invoice cetak/PDF melalui browser, CSV, backup/restore JSON.

## Batasan
Data ada di localStorage browser per origin; tidak ada login, enkripsi aplikasi, cloud sync, audit log, atau kontrol multiuser. Jangan simpan data pelanggan asli sebelum autentikasi, database dan aturan akses diuji. Repository private bukan berarti hosting otomatis private.
Belum ada kalender grid, reminder saat browser ditutup, refund ledger, riwayat pembayaran, arus kas lengkap, resep tersimpan, stok otomatis, template cetak kartu, atau integrasi WhatsApp API. Ongkir diasumsikan titipan; laba produk tidak termasuk selisih biaya kurir. Pembelian persediaan/aset bukan biaya operasional periode. Backup mengandung data pribadi jika pengguna memasukkannya.
Tahap berikut: Supabase Auth, registrasi publik nonaktif, RLS, schema transaksi, cloud backup, testing end-to-end, hosting yang mengizinkan penggunaan bisnis. Jangan commit secret atau data pelanggan ke GitHub.

## Uji manual
- Isi HPP produk, simpan pesanan dua produk, DP dan diskon, cek invoice.
- Tandai selesai dengan tanggal selesai, cek omzet dan HPP bulan tersebut.
- Ubah harga katalog, cek snapshot order lama; pembatalan tidak masuk omzet.
- Uji nomor 08 dan 62 menjadi pelanggan yang sama.
- Uji import chat fiktif, checklist, export dan restore.
- Pengujian browser otomatis belum terverifikasi.
