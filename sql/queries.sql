-- 1. Pembatalan per metode pembayaran
SELECT metode_pembayaran,
       COUNT(*) AS total_pesanan,
       SUM(CASE WHEN status = 'Batal' THEN 1 ELSE 0 END) AS batal,
       ROUND(100.0 * SUM(CASE WHEN status = 'Batal' THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_batal
FROM orders
GROUP BY metode_pembayaran
ORDER BY total_pesanan DESC;

-- 2. Tren pendapatan bulanan dengan CTE dan LAG
WITH bulanan AS (
  SELECT bulan,
         COUNT(*) AS pesanan,
         SUM(CASE WHEN status = 'Selesai' THEN total_pembayaran ELSE 0 END) AS pendapatan
  FROM orders
  GROUP BY bulan
)
SELECT bulan, pesanan, pendapatan,
       LAG(pendapatan) OVER (ORDER BY bulan) AS pendapatan_bulan_lalu,
       ROUND(100.0 * (pendapatan - LAG(pendapatan) OVER (ORDER BY bulan))
             / LAG(pendapatan) OVER (ORDER BY bulan), 1) AS pct_perubahan
FROM bulanan
ORDER BY bulan;

-- 3. Status pesanan per bulan (cek kelengkapan data)
SELECT bulan, status, COUNT(*) AS pesanan
FROM orders
WHERE bulan IN ('2025-09', '2025-10', '2025-11')
GROUP BY bulan, status
ORDER BY bulan, status;

-- 4. Pembatalan per metode, minimal 100 pesanan, dengan pihak pembatal
SELECT metode_pembayaran,
       COUNT(*) AS total_pesanan,
       ROUND(100.0 * SUM(CASE WHEN status = 'Batal' THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_batal,
       SUM(CASE WHEN pihak_batal = 'Pembeli' THEN 1 ELSE 0 END) AS batal_oleh_pembeli,
       SUM(CASE WHEN pihak_batal LIKE 'secara otomatis%' THEN 1 ELSE 0 END) AS batal_oleh_sistem
FROM orders
GROUP BY metode_pembayaran
HAVING COUNT(*) >= 100
ORDER BY pct_batal DESC;

-- 5. Alasan pembatalan otomatis untuk Online Payment dan COD
SELECT metode_pembayaran, alasan_pembatalan, COUNT(*) AS jumlah
FROM orders
WHERE pihak_batal LIKE 'secara otomatis%'
  AND metode_pembayaran IN ('Online Payment', 'COD (Bayar di Tempat)')
GROUP BY metode_pembayaran, alasan_pembatalan
ORDER BY metode_pembayaran, jumlah DESC;
