package controller;

import dao.BukuDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import model.Buku;

public class BukuServlet extends HttpServlet {
    private BukuDAO dao;

    @Override
    public void init() {
        dao = new BukuDAO();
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
            List<Buku> data = dao.getAll(keyword);
            req.setAttribute("data", data);
            req.setAttribute("keyword", keyword != null ? keyword : "");
        } catch (SQLException e) {
            log("Gagal mengambil data buku", e);
            req.setAttribute("errorMessage",
                "Data buku gagal dimuat. Periksa koneksi database db_perpustakaan dan konfigurasi MySQL.");
        }
        req.getRequestDispatcher("buku.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        req.getRequestDispatcher("tambah-buku.jsp").forward(req, resp);
    }

    private void insert(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Buku buku = readFromRequest(req);
        String error = validate(buku);
        if (error != null) {
            req.setAttribute("errorMessage", error);
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("tambah-buku.jsp").forward(req, resp);
            return;
        }

        try {
            dao.insert(buku);
            req.getSession().setAttribute("flashSuccess", "Buku \"" + buku.getJudul() + "\" berhasil ditambahkan.");
            resp.sendRedirect("buku");
        } catch (SQLIntegrityConstraintViolationException e) {
            req.setAttribute("errorMessage", "Kode buku \"" + buku.getKodeBuku() + "\" sudah terdaftar. Gunakan kode lain.");
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("tambah-buku.jsp").forward(req, resp);
        } catch (SQLException e) {
            log("Gagal menambah buku", e);
            req.setAttribute("errorMessage", "Gagal menyimpan buku: " + e.getMessage());
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("tambah-buku.jsp").forward(req, resp);
        }
    }

    private void showEdit(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String kode = req.getParameter("kode");
        if (kode == null || kode.trim().isEmpty()) {
            resp.sendRedirect("buku");
            return;
        }
        try {
            Buku buku = dao.getByKode(kode.trim());
            if (buku == null) {
                req.getSession().setAttribute("flashError", "Data buku tidak ditemukan.");
                resp.sendRedirect("buku");
                return;
            }
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("edit-buku.jsp").forward(req, resp);
        } catch (SQLException e) {
            log("Gagal memuat data edit buku", e);
            req.getSession().setAttribute("flashError", "Gagal memuat data buku.");
            resp.sendRedirect("buku");
        }
    }

    private void update(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        Buku buku = readFromRequest(req);
        String error = validate(buku);
        if (error != null) {
            req.setAttribute("errorMessage", error);
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("edit-buku.jsp").forward(req, resp);
            return;
        }

        try {
            dao.update(buku);
            req.getSession().setAttribute("flashSuccess", "Data buku \"" + buku.getJudul() + "\" berhasil diperbarui.");
            resp.sendRedirect("buku");
        } catch (SQLException e) {
            log("Gagal memperbarui buku", e);
            req.setAttribute("errorMessage", "Gagal memperbarui buku: " + e.getMessage());
            req.setAttribute("buku", buku);
            req.getRequestDispatcher("edit-buku.jsp").forward(req, resp);
        }
    }

    private void delete(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String kode = req.getParameter("kode");
        if (kode != null && !kode.trim().isEmpty()) {
            try {
                dao.delete(kode.trim());
                req.getSession().setAttribute("flashSuccess", "Buku dengan kode \"" + kode.trim() + "\" berhasil dihapus.");
            } catch (SQLIntegrityConstraintViolationException e) {
                req.getSession().setAttribute("flashError",
                    "Buku \"" + kode.trim() + "\" tidak dapat dihapus karena masih tercatat di riwayat peminjaman.");
            } catch (SQLException e) {
                log("Gagal menghapus buku", e);
                req.getSession().setAttribute("flashError", "Gagal menghapus buku: " + e.getMessage());
            }
        }
        resp.sendRedirect("buku");
    }

    private Buku readFromRequest(HttpServletRequest req) throws IOException, ServletException {
        String kode = trimParam(req.getParameter("kode_buku"));
        String judul = trimParam(req.getParameter("judul"));
        String pengarang = trimParam(req.getParameter("pengarang"));
        String penerbit = trimParam(req.getParameter("penerbit"));
        String kategori = trimParam(req.getParameter("kategori"));
        int tahun = parseIntOrDefault(req.getParameter("tahun_terbit"), -1);
        int stok = parseIntOrDefault(req.getParameter("stok"), -1);

        String gambar = handleUpload(req);
        if (gambar == null || gambar.isEmpty()) {
            String customUrl = trimParam(req.getParameter("gambar_url"));
            String preset = trimParam(req.getParameter("gambar_preset"));
            if (!customUrl.isEmpty() && isSafeImageSrc(customUrl)) {
                gambar = customUrl;
            } else if (!preset.isEmpty() && isSafeImageSrc(preset)) {
                gambar = preset;
            } else {
                gambar = Buku.defaultCoverForCategory(kategori);
            }
        }

        return new Buku(kode, judul, pengarang, penerbit, tahun, kategori, stok, gambar);
    }

    private String handleUpload(HttpServletRequest req) {
        String contentType = req.getContentType();
        if (contentType == null || !contentType.toLowerCase(Locale.ROOT).startsWith("multipart/")) {
            return null;
        }
        try {
            Part filePart = req.getPart("gambar_file");
            if (filePart == null || filePart.getSize() <= 0) {
                return null;
            }
            String submitted = filePart.getSubmittedFileName();
            String ext = getSafeImageExtension(submitted);
            if (ext == null) {
                return null;
            }
            String uploadRoot = getServletContext().getRealPath("/assets/images/uploads");
            if (uploadRoot == null) {
                return null;
            }
            File dir = new File(uploadRoot);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            String fileName = "cover-" + UUID.randomUUID().toString().substring(0, 8) + ext;
            Path dest = Paths.get(uploadRoot, fileName);
            try (InputStream in = filePart.getInputStream()) {
                Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
            }
            return "assets/images/uploads/" + fileName;
        } catch (Exception e) {
            log("Upload gambar buku diabaikan/gagal", e);
            return null;
        }
    }

    private String getSafeImageExtension(String filename) {
        if (filename == null) {
            return null;
        }
        String lower = filename.toLowerCase(Locale.ROOT);
        if (lower.endsWith(".png")) return ".png";
        if (lower.endsWith(".jpg") || lower.endsWith(".jpeg")) return ".jpg";
        if (lower.endsWith(".webp")) return ".webp";
        if (lower.endsWith(".gif")) return ".gif";
        return null;
    }

    private boolean isSafeImageSrc(String src) {
        String lower = src.toLowerCase(Locale.ROOT);
        return lower.startsWith("assets/images/")
            || lower.startsWith("https://")
            || lower.startsWith("http://");
    }

    private String validate(Buku b) {
        if (b.getKodeBuku().isEmpty()) return "Kode buku wajib diisi.";
        if (b.getJudul().isEmpty()) return "Judul buku wajib diisi.";
        if (b.getPengarang().isEmpty()) return "Pengarang wajib diisi.";
        if (b.getPenerbit().isEmpty()) return "Penerbit wajib diisi.";
        if (b.getKategori().isEmpty()) return "Kategori wajib dipilih.";
        if (b.getTahunTerbit() < 1900 || b.getTahunTerbit() > 2100) {
            return "Tahun terbit harus berupa angka antara 1900 sampai 2100.";
        }
        if (b.getStok() < 0) {
            return "Stok tidak boleh negatif.";
        }
        return null;
    }

    private String trimParam(String value) {
        return value == null ? "" : value.trim();
    }

    private int parseIntOrDefault(String value, int fallback) {
        if (value == null || value.trim().isEmpty()) {
            return fallback;
        }
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return fallback;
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
