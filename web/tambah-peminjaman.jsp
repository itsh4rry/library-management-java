<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Buku, model.Anggota, util.HtmlUtil" %>
<%
    List<Buku> daftarBuku = (List<Buku>) request.getAttribute("daftarBuku");
    List<Anggota> daftarAnggota = (List<Anggota>) request.getAttribute("daftarAnggota");
    String selectedKode = request.getAttribute("selectedKode") != null ? (String) request.getAttribute("selectedKode") : "";
    String selectedAnggota = request.getAttribute("selectedAnggota") != null ? (String) request.getAttribute("selectedAnggota") : "";
    String tanggalPinjam = request.getAttribute("tanggalPinjam") != null ? (String) request.getAttribute("tanggalPinjam") : "";
    String tanggalKembali = request.getAttribute("tanggalKembali") != null ? (String) request.getAttribute("tanggalKembali") : "";
    String catatan = request.getAttribute("catatan") != null ? (String) request.getAttribute("catatan") : "";
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Pinjam Buku - PerpusApp</title>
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
                        <a href="anggota">Data Anggota</a>
                        <a href="peminjaman" class="active">Peminjaman</a>
                    </nav>
                    <button type="button" id="themeToggle" class="theme-toggle">🌙 Mode Gelap</button>
                </div>
            </div>
        </header>

        <main class="container container-narrow">
            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>📥 Form Peminjaman Buku</h1>
                        <p class="subtitle">Pilih buku tersedia &amp; anggota aktif — stok buku akan berkurang otomatis setelah disimpan</p>
                    </div>
                </div>

                <% if (errorMessage != null) { %>
                    <div class="alert alert-error" role="alert">
                        <span>⚠️ <%= HtmlUtil.escape(errorMessage) %></span>
                        <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                    </div>
                <% } %>

                <div class="form-split">
                    <form action="peminjaman?action=insert" method="post">
                        <div class="form-grid">
                            <div class="form-group full">
                                <label for="borrowBookSelect">Pilih Buku</label>
                                <select id="borrowBookSelect" name="kode_buku" required>
                                    <option value="">-- Pilih Buku yang Tersedia --</option>
                                    <%
                                        if (daftarBuku != null) {
                                            for (Buku b : daftarBuku) {
                                                boolean habis = b.getStok() <= 0;
                                    %>
                                    <option value="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                            data-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                            data-pengarang="<%= HtmlUtil.escape(b.getPengarang()) %>"
                                            data-kategori="<%= HtmlUtil.escape(b.getKategori()) %>"
                                            data-stok="<%= b.getStok() %>"
                                            data-gambar="<%= HtmlUtil.escape(b.getGambar()) %>"
                                            <%= b.getKodeBuku().equals(selectedKode) ? "selected" : "" %>
                                            <%= habis ? "disabled" : "" %>>
                                        <%= HtmlUtil.escape(b.getKodeBuku()) %> - <%= HtmlUtil.escape(b.getJudul()) %> (Stok: <%= b.getStok() %><%= habis ? " - Habis" : "" %>)
                                    </option>
                                    <%
                                            }
                                        }
                                    %>
                                </select>
                            </div>

                            <div class="form-group full">
                                <label for="id_anggota">Pilih Anggota Peminjam (Khusus Status Aktif)</label>
                                <select id="id_anggota" name="id_anggota" required>
                                    <option value="">-- Pilih Anggota --</option>
                                    <%
                                        if (daftarAnggota != null) {
                                            for (Anggota a : daftarAnggota) {
                                                boolean nonaktif = !"Aktif".equals(a.getStatus());
                                    %>
                                    <option value="<%= HtmlUtil.escape(a.getIdAnggota()) %>"
                                            <%= a.getIdAnggota().equals(selectedAnggota) ? "selected" : "" %>
                                            <%= nonaktif ? "disabled" : "" %>>
                                        <%= HtmlUtil.escape(a.getIdAnggota()) %> - <%= HtmlUtil.escape(a.getNama()) %> (<%= HtmlUtil.escape(a.getStatus()) %>)
                                    </option>
                                    <%
                                            }
                                        }
                                    %>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="tanggal_pinjam">Tanggal Pinjam</label>
                                <input type="date" id="tanggal_pinjam" name="tanggal_pinjam"
                                       value="<%= HtmlUtil.escape(tanggalPinjam) %>" required>
                            </div>

                            <div class="form-group">
                                <label for="tanggal_kembali">Batas Tanggal Kembali</label>
                                <input type="date" id="tanggal_kembali" name="tanggal_kembali"
                                       value="<%= HtmlUtil.escape(tanggalKembali) %>" required>
                            </div>

                            <div class="form-group full">
                                <label>Durasi Cepat</label>
                                <div class="chapter-pills">
                                    <button type="button" class="chapter-btn" data-duration-days="3">3 Hari</button>
                                    <button type="button" class="chapter-btn active" data-duration-days="7">7 Hari (Standar)</button>
                                    <button type="button" class="chapter-btn" data-duration-days="14">14 Hari</button>
                                </div>
                            </div>

                            <div class="form-group full">
                                <label for="catatan">Catatan Peminjaman (Opsional)</label>
                                <textarea id="catatan" name="catatan" maxlength="255"
                                          placeholder="Contoh: Untuk bahan referensi kuliah atau penelitian"><%= HtmlUtil.escape(catatan) %></textarea>
                            </div>
                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">✅ Konfirmasi Peminjaman</button>
                            <a href="peminjaman" class="btn btn-secondary">Batal</a>
                        </div>
                    </form>

                    <!-- Live Preview Buku yang Dipilih -->
                    <aside class="preview-panel">
                        <div class="preview-label">📖 Buku yang Akan Dipinjam</div>
                        <article class="book-card">
                            <div class="book-cover-wrap" style="cursor:default;">
                                <img id="borrowPreviewImg" src="assets/images/cover-teknologi.jpg" alt="Sampul Buku">
                                <div class="book-cover-overlay">
                                    <div class="cover-top-badges">
                                        <span id="borrowPreviewKode" class="book-code-pill">PILIH BUKU</span>
                                        <span id="borrowPreviewStok" class="badge badge-green">- eks</span>
                                    </div>
                                    <div id="borrowPreviewJudulCover" class="cover-title-preview">Pilih buku di sebelah kiri</div>
                                </div>
                            </div>
                            <div class="book-card-body">
                                <h3 id="borrowPreviewJudul" class="book-title">Belum ada buku dipilih</h3>
                                <div id="borrowPreviewAuthor" class="book-meta">Silakan pilih buku dari daftar</div>
                                <div class="book-card-footer">
                                    <span id="borrowPreviewKat" class="badge badge-blue">Kategori</span>
                                    <span style="font-size:12px; color:var(--text-muted);">Stok -1 saat dipinjam</span>
                                </div>
                            </div>
                        </article>
                    </aside>
                </div>
            </div>
        </main>

        <script src="assets/app.js"></script>
    </body>
</html>
