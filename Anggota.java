public class Anggota extends User {
    public Anggota(int idUser, String nama, String username, String password, String noTelp) {
        super(idUser, nama, username, password, "Anggota", noTelp);
    }

    @Override
    public void tampilkanMenu() {
        System.out.println("\n[MENU ANGGOTA] - " + nama);
        System.out.println("1. Lihat Katalog Buku");
        System.out.println("2. Ajukan Peminjaman Buku");
    }
}