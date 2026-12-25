<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Anggota, util.HtmlUtil" %>
<%
    Anggota anggota = (Anggota) request.getAttribute("anggota");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String idVal = anggota != null ? anggota.getIdAnggota() : "";
    String namaVal = anggota != null ? anggota.getNama() : "";
    String jkVal = anggota != null ? anggota.getJk() : "";
    String telpVal = anggota != null ? anggota.getNoTelp() : "";
    String alamatVal = anggota != null ? anggota.getAlamat() : "";
    String statusVal = (anggota != null && !anggota.getStatus().isEmpty()) ? anggota.getStatus() : "Aktif";
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tambah Anggota - PerpusApp</title>
        <link rel="stylesheet" href="assets/style.css">
    </head>
    <body>
        <header class="topbar">
            <div class="topbar-inner">
                <a class="brand" href="dashboard">
                    <span class="brand-icon" aria-hidden="true">📚</span>
                    Perpus<span>App</span>
                </a>
                <div class="nav-right">
                    <nav class="nav-links" aria-label="Navigasi utama">
                        <a href="dashboard">Dashboard</a>
                        <a href="buku">Data Buku</a>
                        <a href="anggota" class="active">Data Anggota</a>
                        <a href="peminjaman">Peminjaman</a>
                    </nav>
                    <button type="button" id="themeToggle" class="theme-toggle">🌙 Mode Gelap</button>
                </div>
            </div>
        </header>

        <main class="container" style="max-width:720px;">
            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>➕ Tambah Anggota Baru</h1>
                        <p class="subtitle">Daftarkan anggota perpustakaan baru</p>
                    </div>
                </div>

                <% if (errorMessage != null) { %>
                    <div class="alert alert-error" role="alert">
                        <span>⚠️ <%= HtmlUtil.escape(errorMessage) %></span>
                        <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                    </div>
                <% } %>

                <form action="anggota?action=insert" method="post">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="id_anggota">ID Anggota</label>
                            <input type="text" id="id_anggota" name="id_anggota" maxlength="15"
                                   value="<%= HtmlUtil.escape(idVal) %>" placeholder="Contoh: AGT006" required>
                        </div>

                        <div class="form-group">
                            <label for="status">Status Keanggotaan</label>
                            <select id="status" name="status" required>
                                <option value="Aktif" <%= "Aktif".equals(statusVal) ? "selected" : "" %>>Aktif</option>
                                <option value="Nonaktif" <%= "Nonaktif".equals(statusVal) ? "selected" : "" %>>Nonaktif</option>
                            </select>
                        </div>

                        <div class="form-group full">
                            <label for="nama">Nama Lengkap</label>
                            <input type="text" id="nama" name="nama" maxlength="100"
                                   value="<%= HtmlUtil.escape(namaVal) %>" placeholder="Masukkan nama lengkap" required>
                        </div>

                        <div class="form-group">
                            <label for="jk">Jenis Kelamin</label>
                            <select id="jk" name="jk" required>
                                <option value="">-- Pilih --</option>
                                <option value="L" <%= "L".equals(jkVal) ? "selected" : "" %>>Laki-laki</option>
                                <option value="P" <%= "P".equals(jkVal) ? "selected" : "" %>>Perempuan</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="no_telp">No. Telepon</label>
                            <input type="text" id="no_telp" name="no_telp" maxlength="20"
                                   value="<%= HtmlUtil.escape(telpVal) %>" placeholder="Contoh: 081234567890" required>
                        </div>

                        <div class="form-group full">
                            <label for="alamat">Alamat</label>
                            <textarea id="alamat" name="alamat" placeholder="Masukkan alamat lengkap" required><%= HtmlUtil.escape(alamatVal) %></textarea>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary">💾 Simpan Anggota</button>
                        <a href="anggota" class="btn btn-secondary">Batal</a>
                    </div>
                </form>
            </div>
        </main>

        <script src="assets/app.js"></script>
    </body>
</html>
