package controller;

import dao.AnggotaDAO;
import dao.BukuDAO;
import dao.PeminjamanDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.LinkedHashMap;

public class DashboardServlet extends HttpServlet {
    private BukuDAO bukuDAO;
    private AnggotaDAO anggotaDAO;
    private PeminjamanDAO peminjamanDAO;

    @Override
    public void init() {
        bukuDAO = new BukuDAO();
        anggotaDAO = new AnggotaDAO();
        peminjamanDAO = new PeminjamanDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        try {
            req.setAttribute("totalBuku", bukuDAO.countTotal());
            req.setAttribute("totalStok", bukuDAO.sumStok());
            req.setAttribute("totalAnggota", anggotaDAO.countTotal());
            req.setAttribute("anggotaAktif", anggotaDAO.countAktif());
            req.setAttribute("totalDipinjam", peminjamanDAO.countDipinjam());
            req.setAttribute("featuredBooks", bukuDAO.getAll(null));
            req.setAttribute("categoryCounts", bukuDAO.getCategoryCounts());
        } catch (SQLException e) {
            log("Gagal memuat ringkasan dashboard perpustakaan", e);
            req.setAttribute("totalBuku", 0);
            req.setAttribute("totalStok", 0);
            req.setAttribute("totalAnggota", 0);
            req.setAttribute("anggotaAktif", 0);
            req.setAttribute("totalDipinjam", 0);
            req.setAttribute("featuredBooks", Collections.emptyList());
            req.setAttribute("categoryCounts", new LinkedHashMap<String, Integer>());
            req.setAttribute("errorMessage",
                "Koneksi ke database db_perpustakaan gagal. Pastikan MySQL (XAMPP) aktif dan database sudah dibuat.");
        }
        req.getRequestDispatcher("menuutama.jsp").forward(req, resp);
    }
}
