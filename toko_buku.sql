CREATE DATABASE toko_buku;
USE toko_buku;

-- Tabel Pelanggan
CREATE TABLE pelanggan (
    id_pelanggan INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    no_hp VARCHAR(15)
);

-- Tabel Buku
CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(150) NOT NULL,
    penulis VARCHAR(100),
    harga DECIMAL(10, 2) NOT NULL,
    stok INT NOT NULL
);

-- Tabel Pesanan (Berelasi dengan pelanggan & buku)
CREATE TABLE pesanan (
    id_pesanan INT AUTO_INCREMENT PRIMARY KEY,
    id_pelanggan INT,
    id_buku INT,
    tanggal_pesanan DATE,
    jumlah INT,
    FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan),
    FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
);

-- Menbambah data buku
INSERT INTO buku
(id_buku, judul, penulis, harga, stok)
VALUES
('Cantik itu luka', 'Eka kurniawan', 80000, 5),
('Laut bercerita', 'Leila S. Chudore', 90000, 4),
('Cantik itu luka', 'Eka kurniawan', 80000, 5),
('Cantik itu luka', 'Eka kurniawan', 80000, 5),
('Cantik itu luka', 'Eka kurniawan', 80000, 5);

-- Menambah pelangggan
INSERT INTO pelanggan (nama, email, no_hp)
VALUES
('Budi Santoso', 'budi@email.com', '081234567890'),
('Siti Aminah', 'siti@email.com', '085678901234'),
('Andi Wijaya', 'andi@email.com', '082112345678');

-- Menambha data pesanan
INSERT INTO pesanan (id_pelanggan, id_buku, tanggal_pesanan, jumlah)
VALUES
(1, 2, '2026-12-23', 3),
(2, 1, '2026-12-23', 1);

-- pemfilteran harga
-- Dari termurah ke termahal
SELECT * FROM buku
WHERE harga >= 50000
ORDER BY harga ASC;

-- Dari termahal ke termurah
SELECT * FROM buku
WHERE harga >= 50000
ORDER BY harga DESC;

-- update buku sesuai dengan id buku
UPDATE buku
SET stok = 10
WHERE id_buku = 1;

-- Mengahpus buku berdasarkan id
delete from buku
where id_buku = 1;