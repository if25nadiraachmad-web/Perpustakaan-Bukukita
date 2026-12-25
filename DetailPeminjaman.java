public class DetailPeminjaman {
    private int idDetail;
    private Buku buku;
    private int jumlah;

    public DetailPeminjaman(int idDetail, Buku buku, int jumlah) {
        this.idDetail = idDetail;
        this.buku = buku;
        this.jumlah = jumlah;
    }

    public int getIdDetail() { return idDetail; }
    public Buku getBuku() { return buku; }
    public int getJumlah() { return jumlah; }
}