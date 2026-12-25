package model;

public class Peminjaman {
    private int idPinjam;
    private String kodeBuku;
    private String judulBuku;
    private String gambarBuku;
    private String kategoriBuku;
    private String idAnggota;
    private String namaAnggota;
    private String tanggalPinjam;
    private String tanggalKembali;
    private String tanggalDikembalikan;
    private String status;
    private String catatan;

    public Peminjaman() {
    }

    public Peminjaman(int idPinjam, String kodeBuku, String judulBuku, String gambarBuku,
                      String kategoriBuku, String idAnggota, String namaAnggota,
                      String tanggalPinjam, String tanggalKembali, String tanggalDikembalikan,
                      String status, String catatan) {
        this.idPinjam = idPinjam;
        this.kodeBuku = kodeBuku;
        this.judulBuku = judulBuku;
        this.gambarBuku = gambarBuku;
        this.kategoriBuku = kategoriBuku;
        this.idAnggota = idAnggota;
        this.namaAnggota = namaAnggota;
        this.tanggalPinjam = tanggalPinjam;
        this.tanggalKembali = tanggalKembali;
        this.tanggalDikembalikan = tanggalDikembalikan;
        this.status = status;
        this.catatan = catatan;
    }

    public int getIdPinjam() { return idPinjam; }
    public void setIdPinjam(int idPinjam) { this.idPinjam = idPinjam; }

    public String getKodeBuku() { return kodeBuku; }
    public void setKodeBuku(String kodeBuku) { this.kodeBuku = kodeBuku; }

    public String getJudulBuku() { return judulBuku; }
    public void setJudulBuku(String judulBuku) { this.judulBuku = judulBuku; }

    public String getGambarBuku() {
        return (gambarBuku == null || gambarBuku.trim().isEmpty()) ? Buku.DEFAULT_COVER : gambarBuku;
    }
    public void setGambarBuku(String gambarBuku) { this.gambarBuku = gambarBuku; }

    public String getKategoriBuku() { return kategoriBuku; }
    public void setKategoriBuku(String kategoriBuku) { this.kategoriBuku = kategoriBuku; }

    public String getIdAnggota() { return idAnggota; }
    public void setIdAnggota(String idAnggota) { this.idAnggota = idAnggota; }

    public String getNamaAnggota() { return namaAnggota; }
    public void setNamaAnggota(String namaAnggota) { this.namaAnggota = namaAnggota; }

    public String getTanggalPinjam() { return tanggalPinjam; }
    public void setTanggalPinjam(String tanggalPinjam) { this.tanggalPinjam = tanggalPinjam; }

    public String getTanggalKembali() { return tanggalKembali; }
    public void setTanggalKembali(String tanggalKembali) { this.tanggalKembali = tanggalKembali; }

    public String getTanggalDikembalikan() { return tanggalDikembalikan; }
    public void setTanggalDikembalikan(String tanggalDikembalikan) { this.tanggalDikembalikan = tanggalDikembalikan; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getCatatan() { return catatan == null ? "" : catatan; }
    public void setCatatan(String catatan) { this.catatan = catatan; }
}
