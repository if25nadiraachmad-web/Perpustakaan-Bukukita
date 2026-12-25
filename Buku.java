public class Buku {
    private int idBuku;
    private Kategori kategori;
    private Rak rak;
    private String judul;
    private String penulis;
    private String penerbit;
    private int tahunTerbit;
    private String isbn;
    private int stok;

    public Buku(int idBuku, Kategori kategori, Rak rak, String judul,
                String penulis, String penerbit, int tahunTerbit, String isbn, int stok) {
        this.idBuku = idBuku;
        this.kategori = kategori;
        this.rak = rak;
        this.judul = judul;
        this.penulis = penulis;
        this.penerbit = penerbit;
        this.tahunTerbit = tahunTerbit;
        this.isbn = isbn;
        this.stok = stok;
    }

    public int getIdBuku() { return idBuku; }
    public String getJudul() { return judul; }
    public int getStok() { return stok; }

    public boolean cekStok(int jumlah) {
        return stok >= jumlah;
    }

    public boolean kurangiStok(int jumlah) {
        if (cekStok(jumlah)) {
            stok -= jumlah;
            return true;
        }
        return false;
    }

    public void tambahStok(int jumlah) {
        stok += jumlah;
    }

    public void infoBuku() {
        System.out.println("ID Buku     : " + idBuku);
        System.out.println("Judul       : " + judul + " (" + tahunTerbit + ")");
        System.out.println("Penulis     : " + penulis + " | Penerbit: " + penerbit);
        System.out.println("ISBN        : " + isbn);
        System.out.println("Kategori    : " + kategori.getNamaKategori());
        System.out.println("Lokasi Rak  : " + rak.getKodeRak() + " (" + rak.getLokasiLantai() + ")");
        System.out.println("Sisa Stok   : " + stok);
    }
}