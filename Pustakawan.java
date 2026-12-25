public class Pustakawan extends User {
    public Pustakawan(int idUser, String nama, String username, String password, String noTelp) {
        super(idUser, nama, username, password, "Pustakawan", noTelp);
    }

    @Override
    public void tampilkanMenu() {
        System.out.println("\n[MENU PUSTAKAWAN] - " + nama);
        System.out.println("1. Validasi Peminjaman");
        System.out.println("2. Proses Pengembalian & Denda");
    }
}