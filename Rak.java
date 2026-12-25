public class Rak {
    private int idRak;
    private String kodeRak;
    private String lokasiLantai;

    public Rak(int idRak, String kodeRak, String lokasiLantai) {
        this.idRak = idRak;
        this.kodeRak = kodeRak;
        this.lokasiLantai = lokasiLantai;
    }

    public int getIdRak() { return idRak; }
    public String getKodeRak() { return kodeRak; }
    public String getLokasiLantai() { return lokasiLantai; }
}