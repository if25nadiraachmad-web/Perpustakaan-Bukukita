import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class LogAktivitas {
    private int idLog;
    private User user;
    private String aktivitas;
    private LocalDateTime waktu;

    public LogAktivitas(int idLog, User user, String aktivitas) {
        this.idLog = idLog;
        this.user = user;
        this.aktivitas = aktivitas;
        this.waktu = LocalDateTime.now();
    }

    public void tampilkanLog() {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        System.out.println("[LOG #" + idLog + "] " + waktu.format(fmt) + " | "
                + user.getNama() + " (" + user.getRole() + "): " + aktivitas);
    }
}