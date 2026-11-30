# Analisis Pembatalan Pesanan Toko E-Commerce

Analisis 20.848 pesanan satu toko e-commerce (Des 2023 – Nov 2025) untuk memahami mengapa pesanan dibatalkan dan bagaimana metode pembayaran memengaruhinya. Dibuat dengan Python, SQL, dan Looker Studio.

**Dashboard:** https://datastudio.google.com/reporting/f3fb68c0-acf9-438b-bec4-7c60383bf726

![Dashboard](images/Dashboard.jpg)

## Pertanyaan Bisnis
Mengapa pesanan dibatalkan, dan bagaimana metode pembayaran (terutama COD) memengaruhi pembatalan serta pendapatan toko?

## Sumber Data
"Indonesia E-Commerce Sales & Shipping 2023–2025" oleh BakiTacos, Kaggle, lisensi CC BY-SA 4.0: [tempel tautan Kaggle]

Data satu toko, bukan seluruh UMKM. Data tidak disertakan di repositori ini, silakan unduh dari tautan di atas.

## Tools
Python (pandas), SQL (SQLite), Google Colab, Google Sheets, Looker Studio.

## Data Cleaning
- File dipisah titik koma dan diawali karakter BOM, sehingga dibaca dengan `sep=";"` dan `encoding="utf-8-sig"`.
- Tidak ada `order_id` ganda: tiap baris adalah satu pesanan.
- 1.980 baris (9,5%) tidak punya tanggal pesanan, seluruhnya dari file Desember 2024 (1.214 baris) dan Juli 2025 (766 baris). Bulan pesanan dipulihkan dari nama file; hasilnya cocok 100% dengan tanggal pada baris yang lengkap, sehingga tren bulanan memakai seluruh data. Analisis per hari atau jam hanya memakai baris dengan tanggal lengkap.
- Status pesanan dikelompokkan menjadi Selesai (17.768), Batal (2.830), dan Dalam Proses (250). Seluruh pesanan Dalam Proses ada di November 2025.
- Alasan pembatalan diurai menjadi pihak pembatal (pembeli 1.912, sistem 904, penjual 14) dan alasan singkat.
- Opsi pengiriman dikelompokkan ke kurir utama. Sebanyak 765 pesanan tidak menyebut nama kurir dan ditandai "Tidak jelas".
- 62 pesanan berstatus Selesai bernilai Rp 0: 45 punya barang retur dan 17 berstatus pembayaran dibebaskan. Dampaknya ke rata-rata nilai pesanan sekitar 0,3%.

## Temuan Utama
- 13,6% pesanan dibatalkan (2.830 dari 20.848). Pendapatan dari pesanan selesai sekitar Rp 1,05 miliar.
- Jumlah pesanan naik dari 697 (Jun 2024) menjadi 1.270 (Jul 2024), bertahan di kisaran 950–1.300 sampai Feb 2025, turun ke sekitar 615–825 pada Mar–Jul 2025, lalu pulih ke sekitar 940–1.200 pada Agu–Nov 2025.
- Tingkat pembatalan per metode pembayaran (metode dengan 100+ pesanan): Online Payment 18,5%, SPayLater 14,9%, COD 13,4%, SeaBank 13,3%, Kartu Kredit/Debit 13,1%, Saldo ShopeePay 8,7%.
- COD dipakai di 55% pesanan, sehingga jumlah pembatalannya terbanyak. Namun tingkat pembatalannya mendekati rata-rata toko (13,6%).
- Penyebab pembatalan otomatis berbeda antarmetode: pada Online Payment, 249 dari 296 karena pesanan belum dibayar. Pada COD, 251 dari 339 karena pengiriman gagal.

## Usulan untuk Toko (berdasarkan pola data, belum diuji)
1. Online Payment: kirim pengingat pembayaran sebelum batas waktu habis.
2. COD: konfirmasi alamat dan nomor telepon pembeli sebelum paket dikirim.

## Catatan Proses
Dua tafsiran awal saya revisi setelah data diperiksa ulang:
- Penurunan pendapatan November 2025 sebesar 44% ternyata bukan penurunan nyata. Jumlah pesanan November (1.131) sama dengan September, tetapi 250 pesanan masih dalam proses dan belum dihitung sebagai pendapatan.
- COD terlihat paling bermasalah karena jumlah pembatalannya terbanyak. Setelah dilihat sebagai persentase, tingkat pembatalannya mendekati rata-rata toko, sedangkan Online Payment yang tertinggi.

## Batas Analisis
- Data satu toko, sehingga temuan tidak dapat digeneralisasi ke seluruh UMKM.
- Penyebab naik-turunnya jumlah pesanan tidak ada di data dan tidak dapat disimpulkan.
- November 2025 adalah data sementara: pendapatan bulan itu belum lengkap.
- Metode pembayaran dengan kurang dari 100 pesanan dikeluarkan dari perbandingan, karena persentasenya tidak stabil (misalnya 1 dari 1 pesanan dibatalkan menjadi 100%).
- Hubungan antara metode pembayaran dan pembatalan adalah korelasi, bukan bukti sebab-akibat.
- Rekomendasi adalah usulan berdasarkan pola data dan belum diuji.

## Cara Menjalankan Ulang
1. Unduh dataset dari Kaggle (https://www.kaggle.com/datasets/bakitacos/indonesia-e-commerce-sales-and-shipping-20232025/code).
2. Buka `analisis_pembatalan_pesanan.ipynb` di Google Colab, lalu unggah file zip dataset ke panel Files.
3. Jalankan Runtime → Run all.

## Struktur Repositori
- `analisis_pembatalan_pesanan.ipynb`: notebook analisis (pembersihan data dan SQL)
- `sql/queries.sql`: query SQL
- `images/`: tangkapan layar dashboard

## Penulis
Agung Stiawan · linkedin.com/in/agung-stiawan-0b6990280 · agungstiawan2002@gmail.com
