-- komen (cuma bisa satu baris)
/* komen panjang
tes

*/
-- cntrl + / (shortcut komen) 
-- running 1 query ctrl + enter (petir tengah)

-- Membuat database
Create Database Bunga_Nikita;

-- Create Database mobil;

-- Memilih database / Menggunakan
use Bunga_Nikita;


Create Table pegawai(
	id_pegawai Varchar(10) primary key,
    nama_pegawai Varchar(10) not null,
    almt_pegawai text not null,
    hp_pegawai Varchar(16) not null,
    ttl_pegawai date not null,
    pendidikan_terakhir Varchar(10) not null,
    email_pegawai varchar(20) not null
);

-- Membuat Tingkat Member
/*
table tingkat member
kode tingkat varchar(10) primary key not null
nama_tingkat varchar(10) not null
*/

Create Table Tingkat_Member(
	kode_tingkat varchar(10) primary key not null,
    nama_tingkat varchar(10) not null
);

-- Membuat Table Pelanggan
Create Table pelanggan(
	no_pelanggan varchar(10) primary key,
    nama_pelanggan varchar(20) not null,
    ttl_pelanggan date not null,
    email_pelanggan varchar(20) not null,
    hp_pelanggan varchar(16) not null,
    id_tingkat varchar(10) not null,
    Constraint FK_member_pelanggan foreign key (id_tingkat)
    References Tingkat_Member (kode_tingkat)
    on update cascade on delete cascade
);

/* 
Table kategori dengan kolom
id kategori tipe data varchar 10 primary key
nama kategori tipe data varchar 20 not null

Table bunga
kode bunga varchar 10 primary key
nama bunga varchar 10 not null
stok bunga int not null
harga bunga int not null
kode kategori foreign key ke id kategori table kategori
*/

Create Table kategori(
	id_kategori varchar(10) primary key,
    nama_kategori varchar(20) not null
);

Create Table bunga(
	kode_bunga varchar(10) primary key,
    nama_bunga varchar(20) not null,
    stok_bunga int not null,
    harga_bunga int not null,
    kode_kategori varchar(10) not null,
    Constraint FK_kategori_bunga foreign key (kode_kategori)
    References kategori (id_kategori)
    on update cascade on delete cascade
);

-- mau nambahin FK di luar tabel wajib pakai ALTER table
/*
Alter table nama_table_yang_mau_diubah
add Constraint nama_FK foreign key (kolomFK)
references tablePK (kolomPK)
on update cascade on delete cascade;
*/

/*
Alter table bunga
add Constraint FK_kategori_bunga foreign key (kode_kategori)
references kategori (id_kategori)
on update cascade on delete cascade;
*/

-- Menambahkan Table Pesanan
/*
no pesanan varchar(10) not null
no pelanggan fk dari table pelanggan
kode_bunga fk dari table bunga not null
jumlah pesanan int not null
ttl transaksi date not null
*/

Create Table pesanan(
	no_pesanan varchar(10) not null,
    no_pelanggan varchar(10) not null,
    kode_bunga varchar(10) not null,
    jumlah_pesanan int not null,
    ttl_transaksi date not null
    -- primary key (no_pesanan, no_pelanggan, kode_bunga)
);

Alter table pesanan
add Constraint FK_nomor_pelanggan foreign key (no_pelanggan)
references pelanggan (no_pelanggan)
on update cascade on delete cascade;

Alter table pesanan
add Constraint FK_kode_bunga foreign key (kode_bunga)
references bunga (kode_bunga)
on update cascade on delete cascade;

-- Menambahkan banyak Primary Key
Alter table pesanan
add primary key (no_pesanan, no_pelanggan, kode_bunga);

-- deskripsi table
desc pelanggan;

-- menghapus database
-- drop database bunga_nikita;

-- hapus table tingkat member (kalo ada foreign key, harus hapus foreign key dulu)
alter table pelanggan 
drop foreign key FK_member_pelanggan;
drop table Tingkat_Member;

-- hapus kolom id_tingkat dari tabel pelanggan
alter table pelanggan
drop column id_tingkat;

-- ttl transaksi dari tabel pesanan diganti jadi tgl_transaksi
alter table pesanan
change ttl_transaksi tgl_transaksi date not null;

-- ubah nama table pegawai jadi karyawan
alter table pegawai
rename karyawan;

-- ubah tipe data 
alter table pelanggan
modify email_pelanggan varchar(60) not null;

-- menambahkan kolom dalam tabel (tambahin kolom status pesan pada tabel pesanan)
alter table pesanan
add column status_pesanan varchar(10) not null;

-- untuk menampilkan table bunga
desc bunga; 

-- Hapus table kategori dan hapus kode kategori dari table bunga
alter table bunga
drop foreign key FK_kategori_bunga;
drop table kategori;

alter table bunga
drop column kode_kategori;

-- tambahkan id_pegawai ke table pesanan dan buatkan foreign keynya
alter table pesanan
add column id_pegawai varchar(10) not null;

Alter table pesanan
add Constraint FK_pegawai_pesanan foreign key (id_pegawai)
references karyawan (id_pegawai)
on update cascade on delete cascade;

-- hapus kolom stock bunga
alter table bunga
drop column stok_bunga;

-- MEMASUKKAN DATA KE DALAM TABLE
/*
Untuk insert data, pastikan urutan data yang dimasukkan sesuai dengan urutan kolom 
yang di add ketika membuat table

query insert data
INSERT INTO nama_table values
(___,___,...), -> data baris 1
(___,___,...), -> data baris 2
(___,___,...), -> data baris 3
...
(___,___,...); -> data baris n
*/

Insert into karyawan values
('pgw-01','pranchis','jalan mulia budi','081225962554','1993-07-17','s1','pranchis@gmail.com'),
('pgw-05','agustinus','jalan syukur indah','081332548126','1992-07-15','sma','agus@gmail.com'),
('pgw-06','andy','jalan mulia budi','082184563214','1996-02-14','s1','andy@gmail.com'),
('pgw-08','andhika', 'jalan buaran kemang','083158693248','1995-03-08','sma','dhika@gmail.com'),
('pgw-09','chaterine','jalan mulia budi','085236241584','1994-09-29','s1','caca@gmail.com'),
('pgw-10','dedi','jalan Mahatma','081221112521','1990-10-09','s1','dedi@gmail.com'),
('pgw-11','makkari','jalan mulia budi','085233364851','1990-12-02','s1','makkari@gmail.com'),
('pgw-12','bambang','jalan Mahatma','081221112521','1990-10-09','s1','bambang@gmail.com'),
('pgw-13','dinda','jalan Kesuma','081333112521','1995-10-09','sma','dinda@gmail.com'),
('pgw-14','yura','Jalan Kesuma','0852233451521','1997-11-23','sma','yura@gmail.com');

insert into pelanggan values
('mmb-02','dina','1999-06-15','dina@gmail.com','085546214585'),
('mmb-06','titus','1996-08-02','titus@gmail.com','08122654785'),
('mmb-10','william','1991-10-03','william@gmail.com','08521365487'),
('mmb-15','wendy','1998-10-10','wendy@gmail.com','085222335626'),
('mmb-30','dela','1999-05-12','dela@gmail.com','081222554485'),
('mmb-32','destra','1992-12-20','destra@gmail.com','082114455223'),
('mmb-33','andreas','1999-04-01','andreas@gmail.com','085255236547'),
('mmb-34','marcel','1996-03-02','marcel@gmail.com','081274441255'),
('mmb-35','berliana','1999-05-31','berliana@gmail.com','085288845214');

-- menambahkan table bunga
insert into bunga values
('bnga-01','melati',80000),
('bnga-02','krisan',100000),
('bnga-03','lili',85000),
('bnga-04','mawar',90000),
('bnga-05','baby breath',50000);

desc pesanan;
-- menambahkan table pesanan
insert into pesanan values
('pesan01','mmb-02','bnga-05','5','2024-11-15','Pending','pgw-06'),
('pesan01','mmb-02','bnga-02','3','2024-11-15','Pending','pgw-06'),
('pesan01','mmb-02','bnga-03','4','2024-11-15','Pending','pgw-06'),
('pesan02','mmb-06','bnga-02','6','2024-11-15','Pending','pgw-08'),
('pesan03','mmb-10','bnga-03','7','2024-11-15','Pending','pgw-08');

insert into pesanan values
('pesan04','mmb-30','bnga-01','5','2024-11-24','Pending','pgw-11'),
('pesan04','mmb-30','bnga-03','3','2024-11-24','Pending','pgw-11'),
('pesan05','mmb-34','bnga-01','4',curdate(),'Pending','pgw-13'),
('pesan05','mmb-34','bnga-02','6',curdate(),'Pending','pgw-13'),
('pesan05','mmb-34','bnga-03','6',curdate(),'Pending','pgw-13'),
('pesan05','mmb-34','bnga-05','7',curdate(),'Pending','pgw-13');

-- menampilkan seluruh data dalam suatu table
select * from pesanan;
desc pelanggan;
select nama_pelanggan, ttl_pelanggan from pelanggan;

-- modifikasi nama kolom ketika ditampilkan
select nama_pelanggan as 'Nama Lengkap Pelanggan', ttl_pelanggan as 'Tanggal Lahir' from pelanggan;

-- menampilkan nomor pelanggan yang melakukan pesanan tetapit tidak berulang
select distinct no_pelanggan from pesanan;

-- tampilkan dalam 1 kolom dengan nama kolom 'Detail Pelanggan'
-- dengan isi kolomnya = [nama pelanggan] memiliki nomor hp: [hp pelanggan] dari table pelanggan
select concat (nama_pelanggan, ' memiliki nomor hp: ', hp_pelanggan) as `Detail Pelanggan` from pelanggan;

/*
FUNGSI KLAUSA
1. Order By : Fungsi pengurutan, baik ascending (asc) atau descending (desc)
2. Group By : Fungsi pengelompokkan, sering digunakan bersama
			  Fungsi agregasi: SUM, COUNT, AVG, dll
3. Having   : Menjelaskan kondisi setelah group by, 
			  berbeda dengan where: menyaring data tanpa pengelompokkan
			  having: menyaring data dari fungsi agregasi
4. Where	: Fungsi yang menjelaskan kondisi dari select
*/

-- Tampilkan seluruh data karyawan yang memiliki nama pranchis dan dedi
select * from karyawan where nama_pegawai = 'pranchis' 
or nama_pegawai = 'dedi'
order by ttl_pegawai asc;

-- GROUP BY (tampilkan berapa banyak karyawan yang memiliki pendidikan terakhir yang sama, tapi yang hanya lebih dari 4)
select count(id_pegawai), pendidikan_terakhir from karyawan
group by pendidikan_terakhir
having count(id_pegawai)>4;

-- NOMOR 1
/* Tulis query SQL untuk menampilkan 
jumlah karyawan yang tinggal di setiap alamat, dalam format:
sebanyak [jumlah karyawan] Karyawan tinggal di [alamat]. 
diurutkan berdasarkan jumlah karyawan secara ascending
dan Hanya menampilkan alamat-alamat yang memiliki 
kurang dari 3 karyawan
*/
select concat ('sebanyak', count(id_pegawai), ' karyawan tinggal di ', almt_pegawai) as 'Detail Alamat Pegawai' from karyawan
group by almt_pegawai
having count(id_pegawai)<3
order by count(id_pegawai) asc;

-- NOMOR 2
/* tampilkan harga bunga termahal dan termurah, 
buat didalam 2 kolom terpisah
dengan nama kolom 'Harga Termahal' | 'Harga Termurah'
*/
select max(harga_bunga) as 'Harga Termahal',
min(harga_bunga) as 'Harga Termurah' from bunga;

-- NOMOR 3
-- tampilkan total kuantitas penjualan bunga sejauh ini
select sum(jumlah_pesanan) as 'Kuantitas Penjualan Bunga' from pesanan;

-- NOMOR 4
-- tampilkan banyak nama pelanggan yang lahir di bulan yang sama
-- versi 1
select count(nama_pelanggan) as 'Jumlah Pelanggan',
month(ttl_pelanggan) as 'Bulan' from pelanggan
group by month(ttl_pelanggan);

-- versi 2 (%d %m %y huruf kecil untuk hanya mengambil angka, %D %M %Y untuk dijadikan seperti 1st, 2nd)
select count(nama_pelanggan) as 'Jumlah Pelanggan',
date_format(ttl_pelanggan, '%M') as 'Bulan Lahir' from pelanggan
group by date_format(ttl_pelanggan, '%M')
order by date_format(ttl_pelanggan, '%M') asc;

-- NOMOR 5
/* Tulis query SQL untuk menampilkan:
Nomor pesanan (no_pesanan), nomor pelanggan (no_pelanggan), 
dan tanggal transaksi (tgl_transaksi).
Jumlah bunga yang dipesan untuk setiap transaksi, 
dengan nama kolom banyak pesanan.
Diurutkan berdasarkan jumlah bunga yang dipesan secara 
ascending (dari jumlah terkecil ke terbesar)
*/
select no_pesanan, no_pelanggan, tgl_transaksi,
sum(jumlah_pesanan) as total_bunga from pesanan
group by no_pesanan order by total_bunga asc;

-- jika diminta pengelompokkan berdasarkan banyak jenis bunga yang dibeli
select no_pesanan, no_pelanggan, tgl_transaksi,
count(kode_bunga) as total_bunga from pesanan
group by no_pesanan order by total_bunga asc;

select nama_pegawai from karyawan;

-- tampilkan nama pegawai yang memiliki an dimana saja 
select nama_pegawai from karyawan where nama_pegawai like '%an%';

-- tampilkan nama pegawai yang memiliki huruf an dimana saja
-- tetapi tidak memiliki huruf d 
select nama_pegawai from karyawan where nama_pegawai like '%an%'
and nama_pegawai not like '%d%';
-- tampilakn nama pegawai yg huruf ke3 nya d diakhiri i
select nama_pegawai from karyawan where nama_pegawai like '_d%'
and nama_pegawai like '%i';

-- tampilkan nama pegawai yang di awali huruf a atau diakhiri huruf s
select nama_pegawai from karyawan where nama_pegawai like 'a%'
or nama_pegawai like '%s';

-- tampilkan nama pelanggan yang diakhiri dengan huruf vokal 
select nama_pelanggan from pelanggan where nama_pelanggan regexp '[aiueo]$';

-- tampilakn nama pegawai yang huruf ke 2 nya bukan vokal 
select nama_pegawai from karyawan 
where nama_pegawai regexp '^.[^aiueo]';

-- subtring 
select nama_pegawai from karyawan 
where substr(nama_pegawai,2,1) not in ('a','i','u','e','o');

-- union
-- tampilkan seluruh nama user baik pegawai atau pelanggan 
select nama_pegawai as nama from karyawan 
union select nama_pelanggan as nama_pelanggan from pelanggan;
-- ganjil genap 
-- tampilkan nama pegawai yang lahir di tahun ganjil 

select nama_pegawai, ttl_pegawai from karyawan 
where year(ttl_pegawai) mod(2) !=0;

-- versi 2
select nama_pegawai, date_format(ttl_pegawai, '%D %M %Y')from karyawan 
where date_format(ttl_pegawai, '%Y') %2!=0;


/*
in = perbandingan bnyj value 

between = perbandingan antar value a - b 
*/

-- tampilkan nama bunga yang harganya 8000 dan 10000
-- tampilkan nama bbunga yang harganya 8000 sampai 10000

select nama_bunga, harga_bunga from bunga 
where harga_bunga in (80000,100000);

select nama_bunga, harga_bunga 
from bunga where harga_bunga between 80000 and 100000;

-- select nomor pesanan, nama pelanggan 
select pesanan.no_pelanggan, pelanggan.nama_pelanggan 
from pesanan 
join pelanggan on pelanggan.no_pelanggan = pesanan.no_pelanggan;

select pesanan.no_pesanan, karyawan.nama_pegawai
from pesanan 
join karyawan on karyawan.id_pegawai = pesanan.id_pegawai;

select pesanan.no_pesanan, pelanggan.nama_pelanggan, karyawan.nama_pegawai, bunga.nama_bunga
from pesanan 
join pelanggan on pelanggan.no_pelanggan = pesanan.no_pelanggan
join karyawan on karyawan.id_pegawai = pesanan.id_pegawai
join bunga on bunga.kode_bunga = pesanan.kode_bunga;

update pesanan
set status_pesanan = 'lunas'
where no_pesanan = 'pesan01' and no_pelanggan = 'mmb-02';
-- tampilkan nama pelanggan ama_bunga yang sudah lunas
select pelanggan.nama_pelanggan, bunga.nama_bunga,
pesanan.jumlah_pesanan
from pesanan 
join pelanggan on pelanggan.no_pelanggan = pesanan.no_pelanggan
join bunga on bunga.kode_bunga = pesanan.kode_bunga
where pesanan.status_pesanan = 'lunas';

-- nama oelanggan nama bunga nama pegawai pendidikan terakhir pegawai tapi hanya yang pendidikan terakhirnya SMA
select pelanggan.nama_pelanggan, bunga.nama_bunga, karyawan.nama_pegawai, karyawan.pendidikan_terakhir
from pesanan
join pelanggan on pelanggan.no_pelanggan = pesanan.no_pelanggan
join bunga on bunga.kode_bunga = pesanan.kode_bunga
join karyawan on karyawan.id_pegawai = pesanan.id_pegawai
where karyawan.pendidikan_terakhir = 'sma';

-- nama_pegawai, nama_bunga, ttl_transaksi, ttl trasaksi< 2024-11-25, statuspesanan = pending
select bunga.nama_bunga, karyawan.nama_pegawai, pesanan.tgl_transaksi
from pesanan
join karyawan on karyawan.id_pegawai = pesanan.id_pegawai
join bunga on bunga.kode_bunga = pesanan.kode_bunga
where pesanan.tgl_transaksi < '2024-11-25'
and pesanan.status_pesanan = 'pending';

-- tampilkan nama pelanggan, nama bunga, total jumlag pesananan
-- untuk bunga melati krisan dan lili saja yang total pesanan nya > 3 diurutkan descending berdasarkan jumlah pesanan
select pelanggan.nama_pelanggan, bunga.nama_bunga, sum(pesanan.jumlah_pesanan) as total
from pesanan
join pelanggan on pelanggan.no_pelanggan = pesanan.no_pelanggan
join bunga on bunga.kode_bunga = pesanan.kode_bunga
where bunga.nama_bunga in ('melati','krisan','lili')
group by pesanan.no_pelanggan
having total  >3
order by total desc;

-- tampilkan nama pegawai yang menangani lebih dari 3 pesanan urutkan berdasarkan nama pegawai secara descending
select karyawan.nama_pegawai, count(jumlah_pesanan)
from pesanan
join karyawan on karyawan.id_pegawai = pesanan.id_pegawai
group by pesanan.no_pelanggan
having count(jumlah_pesanan) >3
order by count(jumlah_pesanan) desc;

select * from pesanan;