import java.time.LocalDate;

public class Denda {
    private int idDenda;
    private double nominalDenda;
    private String statusBayar;
    private LocalDate tglBayar;

    public Denda(int idDenda, double nominalDenda, String statusBayar, LocalDate tglBayar) {
        this.idDenda = idDenda;
        this.nominalDenda = nominalDenda;
        this.statusBayar = statusBayar;
        this.tglBayar = tglBayar;
    }

    public double getNominalDenda() { return nominalDenda; }
    public String getStatusBayar() { return statusBayar; }

    public void infoDenda() {
        System.out.println("Nominal Denda : Rp " + nominalDenda);
        System.out.println("Status Bayar  : " + statusBayar + " (Tgl: " + tglBayar + ")");
    }
}