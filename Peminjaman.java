import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class Peminjaman {
    private int idPeminjaman;
    private Anggota anggota;
    private Pustakawan petugas;
    private String kodeBooking;
    private LocalDate tglPinjam;
    private LocalDate tglJatuhTempo;
    private String status;
    private List<DetailPeminjaman> daftarDetail;

    public Peminjaman(int idPeminjaman, Anggota anggota, Pustakawan petugas,
                      String kodeBooking, LocalDate tglPinjam, int durasiHari) {
        this.idPeminjaman = idPeminjaman;
        this.anggota = anggota;
        this.petugas = petugas;
        this.kodeBooking = kodeBooking;
        this.tglPinjam = tglPinjam;
        this.tglJatuhTempo = tglPinjam.plusDays(durasiHari);
        this.status = "Dipinjam";
        this.daftarDetail = new ArrayList<>();
    }

    public void tambahDetail(int idDetail, Buku buku, int jumlah) {
        if (buku.kurangiStok(jumlah)) {
            daftarDetail.add(new DetailPeminjaman(idDetail, buku, jumlah));
            System.out.println("Berhasil meminjam " + jumlah + " eks buku: " + buku.getJudul());
            System.out.println("Kode Booking   : " + kodeBooking);
            System.out.println("Tgl Pinjam     : " + tglPinjam);
            System.out.println("Jatuh Tempo    : " + tglJatuhTempo);
        } else {
            System.out.println("Gagal! Stok buku " + buku.getJudul() + " tidak mencukupi.");
        }
    }

    public void ubahStatusKembali() {
        this.status = "Kembali";
    }

    public int getIdPeminjaman() { return idPeminjaman; }
    public String getKodeBooking() { return kodeBooking; }
    public LocalDate getTglJatuhTempo() { return tglJatuhTempo; }
    public String getStatus() { return status; }
    public List<DetailPeminjaman> getDaftarDetail() { return daftarDetail; }
}