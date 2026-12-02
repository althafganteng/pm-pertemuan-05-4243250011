class Menu {
  final String nama;
  final String harga;
  final String kategori;
  final String deskripsi;

  const Menu({
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.deskripsi,
  });
}

// Daftar menu makanan UMKM Dapur Medan
const List<Menu> daftarMenu = [
  Menu(
    nama: 'Mie Gomak',
    harga: 'Rp15.000',
    kategori: 'Makanan Khas',
    deskripsi: 'Mie lidi khas Medan dengan kuah santan berbumbu.',
  ),
  Menu(
    nama: 'Soto Medan',
    harga: 'Rp20.000',
    kategori: 'Makanan Khas',
    deskripsi: 'Soto ayam dengan kuah santan gurih dan rempah.',
  ),
  Menu(
    nama: 'Nasi Goreng Medan',
    harga: 'Rp18.000',
    kategori: 'Nasi',
    deskripsi: 'Nasi goreng dengan bumbu khas dan telur.',
  ),
  Menu(
    nama: 'Bihun Bebek',
    harga: 'Rp25.000',
    kategori: 'Makanan Khas',
    deskripsi: 'Bihun dengan irisan bebek dan kuah kaldu.',
  ),
];
