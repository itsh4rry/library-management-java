package model;

public class Buku {
    public static final String DEFAULT_COVER = "assets/images/cover-teknologi.jpg";

    private String kodeBuku;
    private String judul;
    private String pengarang;
    private String penerbit;
    private int tahunTerbit;
    private String kategori;
    private int stok;
    private String gambar;

    public Buku() {
        this.gambar = DEFAULT_COVER;
    }

    public Buku(String kodeBuku, String judul, String pengarang, String penerbit,
                int tahunTerbit, String kategori, int stok) {
        this(kodeBuku, judul, pengarang, penerbit, tahunTerbit, kategori, stok, defaultCoverForCategory(kategori));
    }

    public Buku(String kodeBuku, String judul, String pengarang, String penerbit,
                int tahunTerbit, String kategori, int stok, String gambar) {
        this.kodeBuku = kodeBuku;
        this.judul = judul;
        this.pengarang = pengarang;
        this.penerbit = penerbit;
        this.tahunTerbit = tahunTerbit;
        this.kategori = kategori;
        this.stok = stok;
        this.gambar = (gambar == null || gambar.trim().isEmpty())
            ? defaultCoverForCategory(kategori)
            : gambar.trim();
    }

    public static String defaultCoverForCategory(String kategori) {
        if (kategori == null) {
            return DEFAULT_COVER;
        }
        switch (kategori.trim().toLowerCase()) {
            case "fiksi":
                return "assets/images/cover-fiksi.jpg";
            case "bisnis":
                return "assets/images/cover-bisnis.jpg";
            case "sejarah":
                return "assets/images/cover-sejarah.jpg";
            case "sains":
                return "assets/images/cover-sains.jpg";
            case "referensi":
                return "assets/images/cover-referensi.jpg";
            default:
                return DEFAULT_COVER;
        }
    }

    public String getKodeBuku() {
        return kodeBuku;
    }

    public void setKodeBuku(String kodeBuku) {
        this.kodeBuku = kodeBuku;
    }

    public String getJudul() {
        return judul;
    }

    public void setJudul(String judul) {
        this.judul = judul;
    }

    public String getPengarang() {
        return pengarang;
    }

    public void setPengarang(String pengarang) {
        this.pengarang = pengarang;
    }

    public String getPenerbit() {
        return penerbit;
    }

    public void setPenerbit(String penerbit) {
        this.penerbit = penerbit;
    }

    public int getTahunTerbit() {
        return tahunTerbit;
    }

    public void setTahunTerbit(int tahunTerbit) {
        this.tahunTerbit = tahunTerbit;
    }

    public String getKategori() {
        return kategori;
    }

    public void setKategori(String kategori) {
        this.kategori = kategori;
    }

    public int getStok() {
        return stok;
    }

    public void setStok(int stok) {
        this.stok = stok;
    }

    public String getGambar() {
        return (gambar == null || gambar.trim().isEmpty())
            ? defaultCoverForCategory(kategori)
            : gambar;
    }

    public void setGambar(String gambar) {
        this.gambar = (gambar == null || gambar.trim().isEmpty())
            ? defaultCoverForCategory(kategori)
            : gambar.trim();
    }
}
