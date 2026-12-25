package controller;

import dao.AnggotaDAO;
import dao.BukuDAO;
import dao.PeminjamanDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;
import model.Anggota;
import model.Buku;
import model.Peminjaman;

public class PeminjamanServlet extends HttpServlet {
    private PeminjamanDAO peminjamanDAO;
    private BukuDAO bukuDAO;
    private AnggotaDAO anggotaDAO;

    @Override
    public void init() {
        peminjamanDAO = new PeminjamanDAO();
        bukuDAO = new BukuDAO();
        anggotaDAO = new AnggotaDAO();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        doGet(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        if (action == null || action.isEmpty()) {
            action = "list";
        }

        try {
            switch (action) {
                case "new":
                    showForm(req, resp);
                    break;
                case "insert":
                    insert(req, resp);
                    break;
                case "return":
                    returnBook(req, resp);
                    break;
                case "delete":
                    delete(req, resp);
                    break;
                default:
                    list(req, resp);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String keyword = req.getParameter("q");
        transferFlash(req);
        try {
            List<Peminjaman> data = peminjamanDAO.getAll(keyword);
            req.setAttribute("data", data);
            req.setAttribute("totalDipinjam", peminjamanDAO.countDipinjam());
            req.setAttribute("keyword", keyword != null ? keyword : "");
        } catch (SQLException e) {
            log("Gagal mengambil data peminjaman", e);
            req.setAttribute("errorMessage",
                "Data peminjaman gagal dimuat. Pastikan tabel peminjaman sudah dibuat di db_perpustakaan.");
        }
        req.getRequestDispatcher("peminjaman.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        prepareFormAttributes(req);
        String selectedKode = req.getParameter("kode");
        if (selectedKode != null && !selectedKode.trim().isEmpty()) {
            req.setAttribute("selectedKode", selectedKode.trim());
        }
        req.getRequestDispatcher("tambah-peminjaman.jsp").forward(req, resp);
    }

    private void insert(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String kodeBuku = trimParam(req.getParameter("kode_buku"));
        String idAnggota = trimParam(req.getParameter("id_anggota"));
        String tglPinjam = trimParam(req.getParameter("tanggal_pinjam"));
        String tglKembali = trimParam(req.getParameter("tanggal_kembali"));
        String catatan = trimParam(req.getParameter("catatan"));

        String error = validate(kodeBuku, idAnggota, tglPinjam, tglKembali);
        if (error != null) {
            req.setAttribute("errorMessage", error);
            req.setAttribute("selectedKode", kodeBuku);
            req.setAttribute("selectedAnggota", idAnggota);
            req.setAttribute("tanggalPinjam", tglPinjam);
            req.setAttribute("tanggalKembali", tglKembali);
            req.setAttribute("catatan", catatan);
            prepareFormAttributes(req);
            req.getRequestDispatcher("tambah-peminjaman.jsp").forward(req, resp);
            return;
        }

        try {
            peminjamanDAO.pinjamBuku(kodeBuku, idAnggota, tglPinjam, tglKembali, catatan);
            req.getSession().setAttribute("flashSuccess",
                "Peminjaman buku " + kodeBuku + " oleh anggota " + idAnggota + " berhasil dicatat! Stok buku otomatis berkurang 1.");
            resp.sendRedirect("peminjaman");
        } catch (SQLException e) {
            req.setAttribute("errorMessage", e.getMessage());
            req.setAttribute("selectedKode", kodeBuku);
            req.setAttribute("selectedAnggota", idAnggota);
            req.setAttribute("tanggalPinjam", tglPinjam);
            req.setAttribute("tanggalKembali", tglKembali);
            req.setAttribute("catatan", catatan);
            prepareFormAttributes(req);
            req.getRequestDispatcher("tambah-peminjaman.jsp").forward(req, resp);
        }
    }

    private void returnBook(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int id = parseIntOrZero(req.getParameter("id"));
        if (id > 0) {
            try {
                peminjamanDAO.kembalikanBuku(id);
                req.getSession().setAttribute("flashSuccess",
                    "Buku berhasil dikembalikan dan stok perpustakaan otomatis bertambah kembali.");
            } catch (SQLException e) {
                log("Gagal mengembalikan buku", e);
                req.getSession().setAttribute("flashError", "Gagal memproses pengembalian: " + e.getMessage());
            }
        }
        resp.sendRedirect("peminjaman");
    }

    private void delete(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        int id = parseIntOrZero(req.getParameter("id"));
        if (id > 0) {
            try {
                peminjamanDAO.delete(id);
                req.getSession().setAttribute("flashSuccess", "Riwayat peminjaman berhasil dihapus.");
            } catch (SQLException e) {
                log("Gagal menghapus peminjaman", e);
                req.getSession().setAttribute("flashError", "Gagal menghapus peminjaman: " + e.getMessage());
            }
        }
        resp.sendRedirect("peminjaman");
    }

    private void prepareFormAttributes(HttpServletRequest req) throws SQLException {
        List<Buku> daftarBuku = bukuDAO.getAll(null);
        List<Anggota> daftarAnggota = anggotaDAO.getAll(null);
        req.setAttribute("daftarBuku", daftarBuku);
        req.setAttribute("daftarAnggota", daftarAnggota);
        if (req.getAttribute("tanggalPinjam") == null) {
            req.setAttribute("tanggalPinjam", LocalDate.now().toString());
        }
        if (req.getAttribute("tanggalKembali") == null) {
            req.setAttribute("tanggalKembali", LocalDate.now().plusDays(7).toString());
        }
    }

    private String validate(String kodeBuku, String idAnggota, String tglPinjam, String tglKembali) {
        if (kodeBuku.isEmpty()) return "Silakan pilih buku yang ingin dipinjam.";
        if (idAnggota.isEmpty()) return "Silakan pilih anggota peminjam.";
        if (tglPinjam.isEmpty() || tglKembali.isEmpty()) return "Tanggal pinjam dan batas kembali wajib diisi.";
        try {
            LocalDate p = LocalDate.parse(tglPinjam);
            LocalDate k = LocalDate.parse(tglKembali);
            if (k.isBefore(p)) {
                return "Tanggal batas kembali tidak boleh lebih awal dari tanggal pinjam.";
            }
        } catch (Exception e) {
            return "Format tanggal tidak valid.";
        }
        return null;
    }

    private String trimParam(String value) {
        return value == null ? "" : value.trim();
    }

    private int parseIntOrZero(String value) {
        if (value == null || value.trim().isEmpty()) return 0;
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private void transferFlash(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session != null) {
            Object ok = session.getAttribute("flashSuccess");
            if (ok != null) {
                req.setAttribute("successMessage", ok);
                session.removeAttribute("flashSuccess");
            }
            Object err = session.getAttribute("flashError");
            if (err != null) {
                req.setAttribute("errorMessage", err);
                session.removeAttribute("flashError");
            }
        }
    }
}
