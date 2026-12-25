<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Buku, util.HtmlUtil" %>
<%
    Buku buku = (Buku) request.getAttribute("buku");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String kodeVal = buku != null ? buku.getKodeBuku() : "";
    String judulVal = buku != null ? buku.getJudul() : "";
    String pengarangVal = buku != null ? buku.getPengarang() : "";
    String penerbitVal = buku != null ? buku.getPenerbit() : "";
    String tahunVal = (buku != null && buku.getTahunTerbit() > 0) ? String.valueOf(buku.getTahunTerbit()) : "2026";
    String kategoriVal = buku != null ? buku.getKategori() : "";
    String stokVal = (buku != null && buku.getStok() >= 0) ? String.valueOf(buku.getStok()) : "5";
    String gambarVal = buku != null ? buku.getGambar() : "assets/images/cover-teknologi.jpg";
    String[] kategoriList = {"Teknologi", "Fiksi", "Bisnis", "Sains", "Sejarah", "Referensi", "Lainnya"};
    String[][] presetCovers = {
        {"assets/images/cover-teknologi.jpg", "Java / Web"},
        {"assets/images/cover-database.jpg", "Database"},
        {"assets/images/cover-algoritma.jpg", "Algoritma"},
        {"assets/images/cover-fiksi.jpg", "Fiksi"},
        {"assets/images/cover-bisnis.jpg", "Bisnis"},
        {"assets/images/cover-sejarah.jpg", "Sejarah"},
        {"assets/images/cover-sains.jpg", "Sains"},
        {"assets/images/cover-referensi.jpg", "Referensi"}
    };
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tambah Buku - PerpusApp</title>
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
                        <a href="buku" class="active">Data Buku</a>
                        <a href="anggota">Data Anggota</a>
                        <a href="peminjaman">Peminjaman</a>
                    </nav>
                    <button type="button" id="themeToggle" class="theme-toggle">🌙 Mode Gelap</button>
                </div>
            </div>
        </header>

        <main class="container container-narrow">
            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>➕ Tambah Buku Baru</h1>
                        <p class="subtitle">Lengkapi detail buku dan pilih atau unggah gambar sampul dengan pratinjau langsung</p>
                    </div>
                </div>

                <% if (errorMessage != null) { %>
                    <div class="alert alert-error" role="alert">
                        <span>⚠️ <%= HtmlUtil.escape(errorMessage) %></span>
                        <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                    </div>
                <% } %>

                <div class="form-split">
                    <form action="buku?action=insert" method="post" enctype="multipart/form-data">
                        <input type="hidden" id="gambar_preset" name="gambar_preset" value="<%= HtmlUtil.escape(gambarVal) %>">
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="kode_buku">Kode Buku</label>
                                <input type="text" id="kode_buku" name="kode_buku" maxlength="15"
                                       value="<%= HtmlUtil.escape(kodeVal) %>" placeholder="Contoh: BK007" required>
                            </div>

                            <div class="form-group">
                                <label for="kategori">Kategori</label>
                                <select id="kategori" name="kategori" required>
                                    <option value="">-- Pilih Kategori --</option>
                                    <% for (String k : kategoriList) { %>
                                        <option value="<%= k %>" <%= k.equals(kategoriVal) ? "selected" : "" %>><%= k %></option>
                                    <% } %>
                                </select>
                            </div>

                            <div class="form-group full">
                                <label for="judul">Judul Buku</label>
                                <input type="text" id="judul" name="judul" maxlength="150"
                                       value="<%= HtmlUtil.escape(judulVal) %>" placeholder="Masukkan judul buku" required>
                            </div>

                            <div class="form-group">
                                <label for="pengarang">Pengarang</label>
                                <input type="text" id="pengarang" name="pengarang" maxlength="100"
                                       value="<%= HtmlUtil.escape(pengarangVal) %>" placeholder="Nama pengarang" required>
                            </div>

                            <div class="form-group">
                                <label for="penerbit">Penerbit</label>
                                <input type="text" id="penerbit" name="penerbit" maxlength="100"
                                       value="<%= HtmlUtil.escape(penerbitVal) %>" placeholder="Nama penerbit" required>
                            </div>

                            <div class="form-group">
                                <label for="tahun_terbit">Tahun Terbit</label>
                                <input type="number" id="tahun_terbit" name="tahun_terbit" min="1900" max="2100"
                                       value="<%= HtmlUtil.escape(tahunVal) %>" required>
                            </div>

                            <div class="form-group">
                                <label for="stok">Stok (Eksemplar)</label>
                                <input type="number" id="stok" name="stok" min="0"
                                       value="<%= HtmlUtil.escape(stokVal) %>" required>
                            </div>

                            <div class="form-group full">
                                <label>Pilih Sampul Bawaan</label>
                                <div class="cover-picker">
                                    <% for (String[] preset : presetCovers) { %>
                                        <div class="cover-option <%= preset[0].equals(gambarVal) ? "selected" : "" %>" data-cover="<%= preset[0] %>">
                                            <img src="<%= preset[0] %>" alt="Sampul <%= preset[1] %>">
                                            <span><%= preset[1] %></span>
                                        </div>
                                    <% } %>
                                </div>
                            </div>

                            <div class="form-group full">
                                <label for="gambar_file">Atau Unggah Gambar Sampul (Opsional, PNG/JPG/WebP)</label>
                                <input type="file" id="gambar_file" name="gambar_file" accept="image/png,image/jpeg,image/webp,image/gif">
                            </div>

                            <div class="form-group full">
                                <label for="gambar_url">Atau Tempel URL Gambar (Opsional)</label>
                                <input type="text" id="gambar_url" name="gambar_url"
                                       placeholder="https://contoh.com/sampul.jpg">
                            </div>
                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">💾 Simpan Buku</button>
                            <a href="buku" class="btn btn-secondary">Batal</a>
                        </div>
                    </form>

                    <!-- Live Preview Kartu Buku -->
                    <aside class="preview-panel">
                        <div class="preview-label">✨ Pratinjau Kartu Buku (Live)</div>
                        <article class="book-card">
                            <div class="book-cover-wrap" style="cursor:default;">
                                <img id="previewCoverImg" src="<%= HtmlUtil.escape(gambarVal) %>" alt="Pratinjau Sampul">
                                <div class="book-cover-overlay">
                                    <div class="cover-top-badges">
                                        <span id="previewKode" class="book-code-pill">BK007</span>
                                        <span id="previewStok" class="badge badge-green">5 eks</span>
                                    </div>
                                    <div id="previewJudulCover" class="cover-title-preview">Judul Buku Baru</div>
                                </div>
                            </div>
                            <div class="book-card-body">
                                <h3 id="previewJudul" class="book-title">Judul Buku Baru</h3>
                                <div id="previewMeta" class="book-meta">Nama Pengarang &bull; Penerbit (2026)</div>
                                <div class="book-card-footer">
                                    <span id="previewKategori" class="badge badge-blue">Kategori</span>
                                    <span style="font-size:12px; color:var(--text-muted);">Pratinjau</span>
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
