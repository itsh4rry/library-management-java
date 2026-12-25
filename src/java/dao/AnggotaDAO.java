package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Anggota;
import util.DBConnection;

public class AnggotaDAO {

    public List<Anggota> getAll(String keyword) throws SQLException {
        List<Anggota> list = new ArrayList<>();
        boolean hasKeyword = keyword != null && !keyword.trim().isEmpty();
        String sql = hasKeyword
            ? "SELECT id_anggota, nama, jk, no_telp, alamat, status "
              + "FROM anggota "
              + "WHERE id_anggota LIKE ? OR nama LIKE ? OR no_telp LIKE ? OR alamat LIKE ? OR status LIKE ? "
              + "ORDER BY id_anggota ASC"
            : "SELECT id_anggota, nama, jk, no_telp, alamat, status "
              + "FROM anggota ORDER BY id_anggota ASC";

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

    public Anggota getById(String idAnggota) throws SQLException {
        String sql = "SELECT id_anggota, nama, jk, no_telp, alamat, status "
                   + "FROM anggota WHERE id_anggota = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, idAnggota);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    public void insert(Anggota a) throws SQLException {
        String sql = "INSERT INTO anggota (id_anggota, nama, jk, no_telp, alamat, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, a.getIdAnggota());
            stmt.setString(2, a.getNama());
            stmt.setString(3, a.getJk());
            stmt.setString(4, a.getNoTelp());
            stmt.setString(5, a.getAlamat());
            stmt.setString(6, a.getStatus());
            stmt.executeUpdate();
        }
    }

    public void update(Anggota a) throws SQLException {
        String sql = "UPDATE anggota SET nama = ?, jk = ?, no_telp = ?, alamat = ?, status = ? "
                   + "WHERE id_anggota = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, a.getNama());
            stmt.setString(2, a.getJk());
            stmt.setString(3, a.getNoTelp());
            stmt.setString(4, a.getAlamat());
            stmt.setString(5, a.getStatus());
            stmt.setString(6, a.getIdAnggota());
            stmt.executeUpdate();
        }
    }

    public void delete(String idAnggota) throws SQLException {
        String sql = "DELETE FROM anggota WHERE id_anggota = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, idAnggota);
            stmt.executeUpdate();
        }
    }

    public int countTotal() throws SQLException {
        String sql = "SELECT COUNT(*) FROM anggota";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public int countAktif() throws SQLException {
        String sql = "SELECT COUNT(*) FROM anggota WHERE status = 'Aktif'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    private Anggota mapRow(ResultSet rs) throws SQLException {
        return new Anggota(
            rs.getString("id_anggota"),
            rs.getString("nama"),
            rs.getString("jk"),
            rs.getString("no_telp"),
            rs.getString("alamat"),
            rs.getString("status")
        );
    }
}
