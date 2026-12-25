import java.io.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class MainPerpustakaan {
    private static final String FILE_ANGGOTA = "anggota.txt";

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        // 1. Inisialisasi Kategori & Rak
        Kategori kat1 = new Kategori(1, "Fiksi & Pengembangan Diri");
        Kategori kat2 = new Kategori(2, "Novel Populer");
        Kategori kat3 = new Kategori(3, "Novel Petualangan");
        Kategori kat4 = new Kategori(4, "Fiksi Sejarah");

        Rak rak1 = new Rak(1, "R-01", "Lantai 1");
        Rak rak2 = new Rak(2, "R-02", "Lantai 2");
        Rak rak3 = new Rak(3, "R-03", "Lantai 2");

        // 2. Inisialisasi 10 Data Buku
        List<Buku> daftarBuku = new ArrayList<>();
        daftarBuku.add(new Buku(1, kat1, rak1, "Cantik Itu Luka",
                "Eka Kurniawan", "Gramedia Pustaka Utama", 2002, "978-602-03-1258-3", 5));
        daftarBuku.add(new Buku(2, kat1, rak1, "Filosofi Teras",
                "Henry Manampiring", "Kompas Penerbit Buku", 2018, "978-602-412-518-9", 5));
        daftarBuku.add(new Buku(3, kat2, rak2, "Laskar Pelangi",
                "Andrea Hirata", "Bentang Pustaka", 2005, "978-979-3062-79-2", 7));
        daftarBuku.add(new Buku(4, kat3, rak3, "Janji",
                "Tere Liye", "Sabak Grip Nusantara", 2021, "978-623-97262-0-1", 5));
        daftarBuku.add(new Buku(5, kat4, rak3, "Laut Bercerita",
                "Leila S. Chudori", "Kepustakaan Populer Gramedia (KPG)", 2017, "978-602-424-694-5", 6));
        daftarBuku.add(new Buku(6, kat2, rak2, "5 cm",
                "Donny Dhirgantoro", "Grasindo", 2005, "978-979-759-151-9", 6));
        daftarBuku.add(new Buku(7, kat2, rak2, "Perahu Kertas",
                "Dee Lestari", "Bentang Pustaka", 2009, "978-602-8811-49-1", 5));
        daftarBuku.add(new Buku(8, kat2, rak2, "Ayat-Ayat Cinta",
                "Habiburrahman El Shirazy", "Republika", 2004, "978-979-3604-02-2", 4));
        daftarBuku.add(new Buku(9, kat2, rak2, "Bumi Manusia",
                "Pramoedya Ananta Toer", "Lentera Dipantara", 2005, "978-979-97312-3-4", 3));
        daftarBuku.add(new Buku(10, kat2, rak2, "Mariposa",
                "Luluk HF", "Coconut Books", 2018, "978-602-03-3295-6", 7));

        Pustakawan petugas = new Pustakawan(2, "Siti", "siti_admin", "admin123", "08987654321");

        // 3. Muat daftar anggota dari file anggota.txt (tanpa akun bawaan)
        List<Anggota> daftarAnggota = muatAnggotaDariFile();
        Anggota anggotaLogin = null;

        // 4. Menu Awal: Login atau Daftar Baru
        while (anggotaLogin == null) {
            System.out.println("==========================================");
            System.out.println("     SISTEM INFORMASI PERPUSTAKAAN        ");
            System.out.println("==========================================");
            System.out.println("1. Login (Sudah punya akun)");
            System.out.println("2. Daftar Akun Baru");
            System.out.println("0. Keluar");
            System.out.print("Pilih menu: ");
            int pilihan = input.nextInt();
            input.nextLine();

            if (pilihan == 1) {
                if (daftarAnggota.isEmpty()) {
                    System.out.println("Belum ada akun terdaftar. Silakan pilih menu 2 untuk mendaftar dulu.\n");
                    continue;
                }

                System.out.print("\nMasukkan Username: ");
                String user = input.nextLine();
                System.out.print("Masukkan Password: ");
                String pass = input.nextLine();

                for (Anggota a : daftarAnggota) {
                    if (a.login(user, pass)) {
                        anggotaLogin = a;
                        break;
                    }
                }

                if (anggotaLogin == null) {
                    System.out.println("Login gagal! Username atau password salah.\n");
                }

            } else if (pilihan == 2) {
                System.out.println("\n--- FORM PENDAFTARAN ANGGOTA ---");
                System.out.print("Nama Lengkap : ");
                String regNama = input.nextLine();
                System.out.print("Username     : ");
                String regUser = input.nextLine();

                boolean sudahAda = false;
                for (Anggota a : daftarAnggota) {
                    if (a.getUsername().equalsIgnoreCase(regUser)) {
                        sudahAda = true;
                        break;
                    }
                }
                if (sudahAda) {
                    System.out.println("Username sudah terdaftar! Silakan gunakan username lain.\n");
                    continue;
                }

                System.out.print("Password     : ");
                String regPass = input.nextLine();
                System.out.print("No. Telepon  : ");
                String regTelp = input.nextLine();

                int idBaru = daftarAnggota.size() + 1;
                Anggota baru = new Anggota(idBaru, regNama, regUser, regPass, regTelp);
                daftarAnggota.add(baru);
                simpanAnggotaKeFile(baru);

                System.out.println("Pendaftaran berhasil & tersimpan permanen! Silakan pilih menu 1 untuk Login.\n");

            } else if (pilihan == 0) {
                System.out.println("Terima kasih telah menggunakan sistem.");
                input.close();
                return;
            } else {
                System.out.println("Pilihan tidak valid!\n");
            }
        }

        // 5. Tampilkan Menu Anggota & Katalog 10 Buku
        System.out.println("\nLogin Berhasil! Selamat datang, " + anggotaLogin.getNama());
        anggotaLogin.tampilkanMenu();

        System.out.println("\n=== DAFTAR KATALOG 10 BUKU PERPUSTAKAAN ===");
        for (Buku b : daftarBuku) {
            b.infoBuku();
            System.out.println("------------------------------------------");
        }

        // 6. Pilih Buku yang Ingin Dipinjam (1 s.d. 10)
        System.out.print("Masukkan nomor ID buku yang ingin dipinjam (1-10): ");
        int idPilih = input.nextInt();

        if (idPilih < 1 || idPilih > daftarBuku.size()) {
            System.out.println("ID buku tidak ditemukan!");
            input.close();
            return;
        }

        Buku bukuDipilih = daftarBuku.get(idPilih - 1);
        System.out.print("Masukkan jumlah buku yang ingin dipinjam: ");
        int jmlPinjam = input.nextInt();

       // Input lama pinjam agar mudah menguji tepat waktu (<=3 hari) vs terlambat (>3 hari)
        System.out.print("Simulasi pengembalian: buku dikembalikan setelah berapa hari dipinjam? (batas 3 hari): ");
        int hariLalu = input.nextInt();

        Peminjaman trx = new Peminjaman(1, anggotaLogin, petugas, "BK-001", LocalDate.now().minusDays(hariLalu), 3);

         LogAktivitas log1 = new LogAktivitas(1, anggotaLogin, "Mengajukan peminjaman kode BK-001");
        log1.tampilkanLog();
        bukuDipilih.infoBuku();

        // 7. Validasi Pengembalian & Peringatan No. Telepon jika Terlambat (>3 hari)
        System.out.println("\n--- VALIDASI PENGEMBALIAN OLEH PUSTAKAWAN ---");
        petugas.tampilkanMenu();
        Pengembalian kembali = new Pengembalian(1, trx, petugas, LocalDate.now());
        kembali.prosesPengembalian();

        LogAktivitas log2 = new LogAktivitas(2, petugas, "Memproses pengembalian BK-001");
        log2.tampilkanLog();
        bukuDipilih.infoBuku();

        input.close();
    }

    private static List<Anggota> muatAnggotaDariFile() {
        List<Anggota> list = new ArrayList<>();
        File file = new File(FILE_ANGGOTA);
        if (!file.exists()) {
            return list;
        }

        try (BufferedReader br = new BufferedReader(new FileReader(file))) {
            String baris;
            while ((baris = br.readLine()) != null) {
                if (baris.trim().isEmpty()) continue;
                String[] data = baris.split(";");
                if (data.length == 5) {
                    int id = Integer.parseInt(data[0]);
                    list.add(new Anggota(id, data[1], data[2], data[3], data[4]));
                }
            }
        } catch (IOException e) {
            System.out.println("Gagal membaca data anggota: " + e.getMessage());
        }
        return list;
    }

    private static void simpanAnggotaKeFile(Anggota a) {
        try (BufferedWriter bw = new BufferedWriter(new FileWriter(FILE_ANGGOTA, true))) {
            bw.write(a.getIdUser() + ";" + a.getNama() + ";" + a.getUsername() + ";"
                    + a.getPassword() + ";" + a.getNoTelp());
            bw.newLine();
        } catch (IOException e) {
            System.out.println("Gagal menyimpan data anggota: " + e.getMessage());
        }
    }
}