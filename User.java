public abstract class User {
    protected int idUser;
    protected String nama;
    protected String username;
    protected String password;
    protected String role;
    protected String noTelp;

    public User(int idUser, String nama, String username, String password, String role, String noTelp) {
        this.idUser = idUser;
        this.nama = nama;
        this.username = username;
        this.password = password;
        this.role = role;
        this.noTelp = noTelp;
    }

    public int getIdUser() { return idUser; }
    public String getNama() { return nama; }
    public String getRole() { return role; }
    public String getUsername() { return username; }
    public String getPassword() { return password; }
    public String getNoTelp() { return noTelp; }

    public boolean login(String username, String password) {
        return this.username.equals(username) && this.password.equals(password);
    }

    public abstract void tampilkanMenu();
}