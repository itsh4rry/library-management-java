package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Peminjaman;
import util.DBConnection;

public class PeminjamanDAO {

    public List<Peminjaman> getAll(String keyword) throws SQLException {
        List<Peminjaman> list = new ArrayList<>();
        boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
        String baseSql =
            "SELECT p.id_pinjam, p.kode_buku, b.judul AS judul_buku, b.gambar AS gambar_buku, "
            + "b.kategori AS kategori_buku, p.id_anggota, a.nama AS nama_anggota, "
            + "p.tanggal_pinjam, p.tanggal_kembali, p.tanggal_dikembalikan, p.status, p.catatan "
            + "FROM peminjaman p "
            + "JOIN buku b ON p.kode_buku = b.kode_buku "
            + "JOIN anggota a ON p.id_anggota = a.id_anggota ";
        String sql = hasKeyword
            ? baseSql + "WHERE p.kode_buku LIKE ? OR b.judul LIKE ? OR p.id_anggota LIKE ? OR a.nama LIKE ? OR p.status LIKE ? "
              + "ORDER BY p.status ASC, p.id_pinjam DESC"
            : baseSql + "ORDER BY p.status ASC, p.id_pinjam DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            if (hasKeyword) {
                String pattern = "%" + keyword.trim() + "%";
                for (int i = 1; i <= 5; i++) {
                    stmt.setString(i, pattern);
                }
            }
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Date tglDikembalikan = rs.getDate("tanggal_dikembalikan");
                    list.add(new Peminjaman(
                        rs.getInt("id_pinjam"),
                        rs.getString("kode_buku"),
                        rs.getString("judul_buku"),
                        rs.getString("gambar_buku"),
                        rs.getString("kategori_buku"),
                        rs.getString("id_anggota"),
                        rs.getString("nama_anggota"),
                        rs.getDate("tanggal_pinjam").toString(),
                        rs.getDate("tanggal_kembali").toString(),
                        tglDikembalikan != null ? tglDikembalikan.toString() : "",
                        rs.getString("status"),
                        rs.getString("catatan")
                    ));
                }
            }
        }
        return list;
    }

    public int countDipinjam() throws SQLException {
        String sql = "SELECT COUNT(*) FROM peminjaman WHERE status = 'Dipinjam'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public void pinjamBuku(String kodeBuku, String idAnggota, String tanggalPinjam,
                           String tanggalKembali, String catatan) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // 1. Cek status anggota
                try (PreparedStatement cekAnggota = conn.prepareStatement(
                        "SELECT status FROM anggota WHERE id_anggota = ?")) {
                    cekAnggota.setString(1, idAnggota);
                    try (ResultSet rs = cekAnggota.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Anggota dengan ID " + idAnggota + " tidak ditemukan.");
                        }
                        if (!"Aktif".equalsIgnoreCase(rs.getString("status"))) {
                            throw new SQLException("Anggota berstatus Nonaktif dan tidak dapat meminjam buku.");
                        }
                    }
                }

                // 2. Cek & kunci stok buku
                try (PreparedStatement cekBuku = conn.prepareStatement(
                        "SELECT stok FROM buku WHERE kode_buku = ? FOR UPDATE")) {
                    cekBuku.setString(1, kodeBuku);
                    try (ResultSet rs = cekBuku.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Buku dengan kode " + kodeBuku + " tidak ditemukan.");
                        }
                        if (rs.getInt("stok") <= 0) {
                            throw new SQLException("Stok buku habis. Tidak dapat dipinjam saat ini.");
                        }
                    }
                }

                // 3. Kurangi stok buku
                try (PreparedStatement updateStok = conn.prepareStatement(
                        "UPDATE buku SET stok = stok - 1 WHERE kode_buku = ?")) {
                    updateStok.setString(1, kodeBuku);
                    updateStok.executeUpdate();
                }

                // 4. Catat transaksi peminjaman
                try (PreparedStatement insertPinjam = conn.prepareStatement(
                        "INSERT INTO peminjaman (kode_buku, id_anggota, tanggal_pinjam, tanggal_kembali, status, catatan) "
                        + "VALUES (?, ?, ?, ?, 'Dipinjam', ?)")) {
                    insertPinjam.setString(1, kodeBuku);
                    insertPinjam.setString(2, idAnggota);
                    insertPinjam.setDate(3, Date.valueOf(tanggalPinjam));
                    insertPinjam.setDate(4, Date.valueOf(tanggalKembali));
                    insertPinjam.setString(5, catatan != null ? catatan : "");
                    insertPinjam.executeUpdate();
                }

                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public void kembalikanBuku(int idPinjam) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                String kodeBuku;
                String status;
                try (PreparedStatement cek = conn.prepareStatement(
                        "SELECT kode_buku, status FROM peminjaman WHERE id_pinjam = ? FOR UPDATE")) {
                    cek.setInt(1, idPinjam);
                    try (ResultSet rs = cek.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Data peminjaman tidak ditemukan.");
                        }
                        kodeBuku = rs.getString("kode_buku");
                        status = rs.getString("status");
                    }
                }

                if ("Dipinjam".equals(status)) {
                    try (PreparedStatement updPinjam = conn.prepareStatement(
                            "UPDATE peminjaman SET status = 'Dikembalikan', tanggal_dikembalikan = CURDATE() WHERE id_pinjam = ?")) {
                        updPinjam.setInt(1, idPinjam);
                        updPinjam.executeUpdate();
                    }
                    try (PreparedStatement updStok = conn.prepareStatement(
                            "UPDATE buku SET stok = stok + 1 WHERE kode_buku = ?")) {
                        updStok.setString(1, kodeBuku);
                        updStok.executeUpdate();
                    }
                }

                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    public void delete(int idPinjam) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                String kodeBuku = null;
                String status = null;
                try (PreparedStatement cek = conn.prepareStatement(
                        "SELECT kode_buku, status FROM peminjaman WHERE id_pinjam = ? FOR UPDATE")) {
                    cek.setInt(1, idPinjam);
                    try (ResultSet rs = cek.executeQuery()) {
                        if (rs.next()) {
                            kodeBuku = rs.getString("kode_buku");
                            status = rs.getString("status");
                        }
                    }
                }

                if (kodeBuku != null) {
                    if ("Dipinjam".equals(status)) {
                        try (PreparedStatement updStok = conn.prepareStatement(
                                "UPDATE buku SET stok = stok + 1 WHERE kode_buku = ?")) {
                            updStok.setString(1, kodeBuku);
                            updStok.executeUpdate();
                        }
                    }
                    try (PreparedStatement del = conn.prepareStatement(
                            "DELETE FROM peminjaman WHERE id_pinjam = ?")) {
                        del.setInt(1, idPinjam);
                        del.executeUpdate();
                    }
                }

                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }
}
