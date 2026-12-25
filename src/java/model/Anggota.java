package model;

public class Anggota {
    private String idAnggota;
    private String nama;
    private String jk;
    private String noTelp;
    private String alamat;
    private String status;

    public Anggota() {
    }

    public Anggota(String idAnggota, String nama, String jk, String noTelp, String alamat, String status) {
        this.idAnggota = idAnggota;
        this.nama = nama;
        this.jk = jk;
        this.noTelp = noTelp;
        this.alamat = alamat;
        this.status = status;
    }

    public String getIdAnggota() {
        return idAnggota;
    }

    public void setIdAnggota(String idAnggota) {
        this.idAnggota = idAnggota;
    }

    public String getNama() {
        return nama;
    }

    public void setNama(String nama) {
        this.nama = nama;
    }

    public String getJk() {
        return jk;
    }

    public void setJk(String jk) {
        this.jk = jk;
    }

    public String getNoTelp() {
        return noTelp;
    }

    public void setNoTelp(String noTelp) {
        this.noTelp = noTelp;
    }

    public String getAlamat() {
        return alamat;
    }

    public void setAlamat(String alamat) {
        this.alamat = alamat;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
