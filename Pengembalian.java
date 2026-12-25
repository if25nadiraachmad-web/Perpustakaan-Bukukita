import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class Pengembalian {
    private int idPengembalian;
    private Peminjaman peminjaman;
    private Pustakawan petugas;
    private LocalDate tglKembali;
    private Denda denda;

    public Pengembalian(int idPengembalian, Peminjaman peminjaman, Pustakawan petugas, LocalDate tglKembali) {
        this.idPengembalian = idPengembalian;
        this.peminjaman = peminjaman;
        this.petugas = petugas;
        this.tglKembali = tglKembali;
    }

    public void prosesPengembalian() {
        long hariTerlambat = ChronoUnit.DAYS.between(peminjaman.getTglJatuhTempo(), tglKembali);

        if (hariTerlambat > 0) {
            double totalDenda = hariTerlambat * 2000;
            this.denda = new Denda(idPengembalian, totalDenda, "Lunas", tglKembali);
            System.out.println("Terlambat " + hariTerlambat + " hari!");
            denda.infoDenda();
        } else {
            System.out.println("Pengembalian tepat waktu. Tidak ada denda.");
        }

        peminjaman.ubahStatusKembali();

        for (DetailPeminjaman detail : peminjaman.getDaftarDetail()) {
            detail.getBuku().tambahStok(detail.getJumlah());
        }

        System.out.println("Status Peminjaman " + peminjaman.getKodeBooking() + " diperbarui menjadi: " + peminjaman.getStatus());
    }
}