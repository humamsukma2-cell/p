-- 1: STATISTIK BUKU

-- 1. Menghitung total seluruh buku (jumlah baris dalam tabel)
SELECT COUNT(*) AS total_buku
FROM buku;

-- 2. Menghitung total nilai inventaris (harga × stok semua buku)
SELECT SUM(harga * stok) AS total_nilai_inventaris
FROM buku;

-- 3. Menghitung rata-rata harga semua buku
SELECT AVG(harga) AS rata_rata_harga
FROM buku;

-- 4. Menampilkan buku dengan harga tertinggi (urutkan dari terbesar, ambil 1)
SELECT judul, harga
FROM buku
ORDER BY harga DESC
LIMIT 1;

-- 5. Menampilkan buku dengan stok terbanyak
SELECT judul, stok
FROM buku
ORDER BY stok DESC
LIMIT 1;

-- 2: FILTER DAN PENCARIAN

-- 1. Ambil buku kategori Programming dengan harga < 100.000
SELECT judul, kategori, harga
FROM buku
WHERE kategori = 'Programming'
AND harga < 100000;

-- 2. Cari buku yang judulnya mengandung kata "PHP" atau "MySQL"
-- LIKE '%kata%' artinya mengandung kata tersebut
SELECT judul, kategori, pengarang
FROM buku
WHERE judul LIKE '%PHP%'
OR judul LIKE '%MySQL%';

-- 3. Ambil buku yang diterbitkan tahun 2024
SELECT judul, pengarang, tahun_terbit
FROM buku
WHERE tahun_terbit = 2024;

-- 4. Ambil buku dengan stok antara 5 sampai 10
SELECT judul, stok
FROM buku
WHERE stok BETWEEN 5 AND 10;

-- 5. Ambil buku yang ditulis oleh pengarang tertentu
SELECT judul, pengarang, harga
FROM buku
WHERE pengarang = 'Budi Raharjo';


-- 3: GROUPING DAN AGREGASI

-- 1. Hitung jumlah buku dan total stok per kategori
SELECT kategori,
       COUNT(*) AS jumlah_buku,    -- jumlah buku per kategori
       SUM(stok) AS total_stok     -- total stok per kategori
FROM buku
GROUP BY kategori;

-- 2. Hitung rata-rata harga per kategori
SELECT kategori,
       AVG(harga) AS rata_rata_harga
FROM buku
GROUP BY kategori;

-- 3. Cari kategori dengan total nilai inventaris terbesar
SELECT kategori,
       SUM(harga * stok) AS total_nilai_inventaris
FROM buku
GROUP BY kategori
ORDER BY total_nilai_inventaris DESC  -- urut dari terbesar
LIMIT 1;                              -- ambil 1 teratas


-- 4: UPDATE DATA

-- 1. Naikkan harga buku kategori Programming sebesar 5%
UPDATE buku
SET harga = harga * 1.05   -- dikali 1.05 = naik 5%
WHERE kategori = 'Programming';

-- 2. Tambah stok 10 untuk buku yang stoknya kurang dari 5
UPDATE buku
SET stok = stok + 10
WHERE stok < 5;


-- 5: LAPORAN KHUSUS

-- 1. Tampilkan buku yang stoknya sedikit (perlu restock)
SELECT judul, kategori, pengarang, stok
FROM buku
WHERE stok < 5
ORDER BY stok ASC;   -- dari stok paling kecil

-- 2. Tampilkan 5 buku dengan harga termahal
SELECT judul, kategori, pengarang, harga
FROM buku
ORDER BY harga DESC  -- dari harga tertinggi
LIMIT 5;