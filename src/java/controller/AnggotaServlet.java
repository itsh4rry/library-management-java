package controller;

import dao.AnggotaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;
import model.Anggota;

public class AnggotaServlet extends HttpServlet {
    private AnggotaDAO dao;

    @Override
    public void init() {
        dao = new AnggotaDAO();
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
                case "edit":
                    showEdit(req, resp);
                    break;
                case "update":
                    update(req, resp);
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
            List<Anggota> data = dao.getAll(keyword);
            req.setAttribute("data", data);
            req.setAttribute("keyword", keyword != null ? keyword : "");
        } catch (SQLException e) {
            log("Gagal mengambil data anggota", e);
            req.setAttribute("errorMessage",
                "Data anggota gagal dimuat. Periksa koneksi database db_perpustakaan dan konfigurasi MySQL.");
        }
        req.getRequestDispatcher("anggota.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.getRequestDispatcher("tambah-anggota.jsp").forward(req, resp);
    }

    private void insert(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Anggota anggota = readFromRequest(req);
        String error = validate(anggota);
        if (error != null) {
            req.setAttribute("errorMessage", error);
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("tambah-anggota.jsp").forward(req, resp);
            return;
        }

        try {
            dao.insert(anggota);
            req.getSession().setAttribute("flashSuccess", "Anggota \"" + anggota.getNama() + "\" berhasil ditambahkan.");
            resp.sendRedirect("anggota");
        } catch (SQLIntegrityConstraintViolationException e) {
            req.setAttribute("errorMessage", "ID Anggota \"" + anggota.getIdAnggota() + "\" sudah terdaftar. Gunakan ID lain.");
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("tambah-anggota.jsp").forward(req, resp);
        } catch (SQLException e) {
            log("Gagal menambah anggota", e);
            req.setAttribute("errorMessage", "Gagal menyimpan anggota: " + e.getMessage());
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("tambah-anggota.jsp").forward(req, resp);
        }
    }

    private void showEdit(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String id = req.getParameter("id");
        if (id == null || id.trim().isEmpty()) {
            resp.sendRedirect("anggota");
            return;
        }
        try {
            Anggota anggota = dao.getById(id.trim());
            if (anggota == null) {
                req.getSession().setAttribute("flashError", "Data anggota tidak ditemukan.");
                resp.sendRedirect("anggota");
                return;
            }
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("edit-anggota.jsp").forward(req, resp);
        } catch (SQLException e) {
            log("Gagal memuat data edit anggota", e);
            req.getSession().setAttribute("flashError", "Gagal memuat data anggota.");
            resp.sendRedirect("anggota");
        }
    }

    private void update(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Anggota anggota = readFromRequest(req);
        String error = validate(anggota);
        if (error != null) {
            req.setAttribute("errorMessage", error);
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("edit-anggota.jsp").forward(req, resp);
            return;
        }

        try {
            dao.update(anggota);
            req.getSession().setAttribute("flashSuccess", "Data anggota \"" + anggota.getNama() + "\" berhasil diperbarui.");
            resp.sendRedirect("anggota");
        } catch (SQLException e) {
            log("Gagal memperbarui anggota", e);
            req.setAttribute("errorMessage", "Gagal memperbarui anggota: " + e.getMessage());
            req.setAttribute("anggota", anggota);
            req.getRequestDispatcher("edit-anggota.jsp").forward(req, resp);
        }
    }

    private void delete(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String id = req.getParameter("id");
        if (id != null && !id.trim().isEmpty()) {
            try {
                dao.delete(id.trim());
                req.getSession().setAttribute("flashSuccess", "Anggota dengan ID \"" + id.trim() + "\" berhasil dihapus.");
            } catch (SQLIntegrityConstraintViolationException e) {
                req.getSession().setAttribute("flashError",
                    "Anggota \"" + id.trim() + "\" tidak dapat dihapus karena masih memiliki riwayat peminjaman.");
            } catch (SQLException e) {
                log("Gagal menghapus anggota", e);
                req.getSession().setAttribute("flashError", "Gagal menghapus anggota: " + e.getMessage());
            }
        }
        resp.sendRedirect("anggota");
    }

    private Anggota readFromRequest(HttpServletRequest req) {
        return new Anggota(
            trimParam(req.getParameter("id_anggota")),
            trimParam(req.getParameter("nama")),
            trimParam(req.getParameter("jk")),
            trimParam(req.getParameter("no_telp")),
            trimParam(req.getParameter("alamat")),
            trimParam(req.getParameter("status"))
        );
    }

    private String validate(Anggota a) {
        if (a.getIdAnggota().isEmpty()) return "ID Anggota wajib diisi.";
        if (a.getNama().isEmpty()) return "Nama anggota wajib diisi.";
        if (!"L".equals(a.getJk()) && !"P".equals(a.getJk())) return "Jenis kelamin wajib dipilih.";
        if (a.getNoTelp().isEmpty()) return "Nomor telepon wajib diisi.";
        if (a.getAlamat().isEmpty()) return "Alamat wajib diisi.";
        if (!"Aktif".equals(a.getStatus()) && !"Nonaktif".equals(a.getStatus())) return "Status keanggotaan wajib dipilih.";
        return null;
    }

    private String trimParam(String value) {
        return value == null ? "" : value.trim();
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
