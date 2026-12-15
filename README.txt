FIRMAN MARKETING — PAKET WEBSITE SIAP DEPLOY NETLIFY

APA YANG SUDAH ADA
- Website publik responsif: index.html
- Halaman admin dasar: admin.html (login + tambah properti)
- Foto banner yang Anda unggah: assets/cover-asli.png
- Tombol WhatsApp ke +62 852-1044-5086
- Halaman kebijakan privasi, syarat, dan 404
- SEO dasar, robots.txt, sitemap.xml, dan header keamanan Netlify
- SQL Supabase dengan allowlist admin (bukan semua akun login boleh mengelola data)

LANGKAH 1 — TAYANGKAN WEBSITE PUBLIK GRATIS
1. Di HP Android, buka Chrome dan masuk ke https://app.netlify.com/drop
2. Login/daftar Netlify.
3. Ekstrak ZIP ini terlebih dahulu. Pastikan folder hasil ekstrak berisi index.html, styles.css, app.js, dan folder assets.
4. Unggah folder firman-marketing-site ke area Netlify Drop. Jika HP tidak bisa memilih folder, ekstrak ZIP menggunakan aplikasi Files lalu coba unggah foldernya dari pengelola file; atau gunakan komputer.
5. Tunggu proses deploy selesai. Netlify akan memberikan alamat berakhiran netlify.app.
6. Buka alamat itu. Uji tombol WhatsApp dan tampilan di HP.

PENTING: Saya tidak dapat masuk atau menerbitkan ke akun Netlify Anda dari sini. Anda perlu melakukan langkah unggah menggunakan akun milik Anda, lalu kirimkan alamat netlify.app yang diberikan agar saya bisa membantu memeriksa hasilnya.

LANGKAH 2 — AKTIFKAN LOGIN ADMIN DAN DATABASE (SUPABASE)
1. Buat project di https://supabase.com/.
2. Di SQL Editor, jalankan seluruh isi file supabase.sql.
3. Di Authentication > Users, buat akun admin menggunakan email Anda dan kata sandi yang kuat.
4. Salin User ID (UUID) akun tersebut.
5. Kembali ke SQL Editor dan jalankan:
   insert into public.admin_users (user_id) values ('GANTI_DENGAN_USER_ID_ADMIN');
   Ganti teks di dalam tanda petik dengan User ID asli.
6. Di Project Settings > API, salin Project URL dan anon/public key.
7. Isi kedua nilai itu di config.js pada SUPABASE_URL dan SUPABASE_ANON_KEY.
8. Deploy ulang folder ke Netlify.
9. Buka alamat website Anda/admin.html dan login.

KEAMANAN
- Jangan memasukkan service_role key ke config.js atau file frontend.
- Jangan membagikan kata sandi, token, atau key rahasia di chat.
- SQL membatasi pengelolaan properti dan pembacaan masukan hanya untuk UUID di tabel admin_users. Jangan beri akses SQL Editor kepada pihak lain.
- Form masukan publik tersimpan di database setelah Supabase dikonfigurasi. Form belum dilengkapi CAPTCHA/rate limit produksi.

BATASAN FITUR SAAT INI — BELUM BOLEH DIANGGAP AKTIF
Paket ini adalah versi awal website publik dan dashboard admin dasar, bukan seluruh sistem pada master prompt. Belum tersedia: pengaduan bertiket dan balasan/status, upload file/brosur dari dashboard, galeri multi-foto, pengelolaan promo dari dashboard, moderasi rating/testimoni, analytics, notifikasi, backup otomatis, serta editor semua konten. Fitur-fitur tersebut perlu pengembangan backend dan pengujian tambahan.

DOMAIN FIRMANMARKETING.COM
Domain harus sudah dimiliki/dibeli. Setelah website terbit, di Netlify buka Site configuration > Domain management > Add a domain, masukkan firmanmarketing.com, lalu ikuti catatan DNS yang ditampilkan Netlify pada penyedia domain Anda. HTTPS akan diproses Netlify setelah DNS benar.
