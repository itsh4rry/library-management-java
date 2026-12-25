package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import model.Buku;
import util.DBConnection;

public class BukuDAO {

    public List<Buku> getAll(String keyword) throws SQLException {
        List<Buku> list = new ArrayList<>();
        boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
        String sql = hasKeyword
            ? "SELECT kode_buku, judul, pengarang, penerbit, tahun_terbit, kategori, stok, gambar "
              + "FROM buku "
              + "WHERE kode_buku LIKE ? OR judul LIKE ? OR pengarang LIKE ? OR penerbit LIKE ? OR kategori LIKE ? "
              + "ORDER BY kode_buku ASC"
            : "SELECT kode_buku, judul, pengarang, penerbit, tahun_terbit, kategori, stok, gambar "
              + "FROM buku ORDER BY kode_buku ASC";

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
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public Buku getByKode(String kodeBuku) throws SQLException {
        String sql = "SELECT kode_buku, judul, pengarang, penerbit, tahun_terbit, kategori, stok, gambar "
                   + "FROM buku WHERE kode_buku = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, kodeBuku);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    public void insert(Buku b) throws SQLException {
        String sql = "INSERT INTO buku (kode_buku, judul, pengarang, penerbit, tahun_terbit, kategori, stok, gambar) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, b.getKodeBuku());
            stmt.setString(2, b.getJudul());
            stmt.setString(3, b.getPengarang());
            stmt.setString(4, b.getPenerbit());
            stmt.setInt(5, b.getTahunTerbit());
            stmt.setString(6, b.getKategori());
            stmt.setInt(7, b.getStok());
            stmt.setString(8, b.getGambar());
            stmt.executeUpdate();
        }
    }

    public void update(Buku b) throws SQLException {
        String sql = "UPDATE buku SET judul = ?, pengarang = ?, penerbit = ?, tahun_terbit = ?, kategori = ?, stok = ?, gambar = ? "
                   + "WHERE kode_buku = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, b.getJudul());
            stmt.setString(2, b.getPengarang());
            stmt.setString(3, b.getPenerbit());
            stmt.setInt(4, b.getTahunTerbit());
            stmt.setString(5, b.getKategori());
            stmt.setInt(6, b.getStok());
            stmt.setString(7, b.getGambar());
            stmt.setString(8, b.getKodeBuku());
            stmt.executeUpdate();
        }
    }

    public void delete(String kodeBuku) throws SQLException {
        String sql = "DELETE FROM buku WHERE kode_buku = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, kodeBuku);
            stmt.executeUpdate();
        }
    }

    public int countTotal() throws SQLException {
        String sql = "SELECT COUNT(*) FROM buku";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public int sumStok() throws SQLException {
        String sql = "SELECT COALESCE(SUM(stok), 0) FROM buku";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public Map<String, Integer> getCategoryCounts() throws SQLException {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT kategori, COUNT(*) AS jumlah FROM buku GROUP BY kategori ORDER BY jumlah DESC, kategori ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("kategori"), rs.getInt("jumlah"));
            }
        }
        return map;
    }

    private Buku mapRow(ResultSet rs) throws SQLException {
        return new Buku(
            rs.getString("kode_buku"),
            rs.getString("judul"),
            rs.getString("pengarang"),
            rs.getString("penerbit"),
            rs.getInt("tahun_terbit"),
            rs.getString("kategori"),
            rs.getInt("stok"),
            rs.getString("gambar")
        );
    }
}
