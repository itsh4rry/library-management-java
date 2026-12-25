<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.net.URLEncoder, model.Buku, util.HtmlUtil" %>
<%
    List<Buku> list = (List<Buku>) request.getAttribute("data");
    String keyword = request.getAttribute("keyword") != null ? (String) request.getAttribute("keyword") : "";
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String[] filterCats = {"Teknologi", "Fiksi", "Bisnis", "Sains", "Sejarah", "Referensi"};
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Data Buku - PerpusApp</title>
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

        <main class="container">
            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>📚 Master Data Buku</h1>
                        <p class="subtitle">Baca cuplikan halaman berdasarkan kategori, pinjam buku langsung, atau kelola data CRUD</p>
                    </div>
                    <div style="display:flex; gap:8px; flex-wrap:wrap;">
                        <a href="peminjaman?action=new" class="btn btn-secondary">📥 Pinjam Buku</a>
                        <a href="buku?action=new" class="btn btn-primary">+ Tambah Buku</a>
                    </div>
                </div>

                <% if (successMessage != null) { %>
                    <div class="alert alert-success" role="status">
                        <span>✅ <%= HtmlUtil.escape(successMessage) %></span>
                        <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                    </div>
                <% } %>
                <% if (errorMessage != null) { %>
                    <div class="alert alert-error" role="alert">
                        <span>⚠️ <%= HtmlUtil.escape(errorMessage) %></span>
                        <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                    </div>
                <% } %>

                <div class="toolbar">
                    <form class="search-form" action="buku" method="get">
                        <input id="liveFilterInput" type="text" name="q" value="<%= HtmlUtil.escape(keyword) %>"
                               placeholder="Ketik untuk filter cepat atau tekan Cari (judul, pengarang, kode)...">
                        <button type="submit" class="btn btn-secondary">Cari</button>
                        <% if (!keyword.isEmpty()) { %>
                            <a href="buku" class="btn btn-secondary">Reset</a>
                        <% } %>
                    </form>

                    <div class="toolbar-controls">
                        <select id="sortSelect" aria-label="Urutkan buku">
                            <option value="kode">Urut: Kode Buku</option>
                            <option value="judul">Urut: Judul (A-Z)</option>
                            <option value="tahun">Urut: Tahun Terbaru</option>
                            <option value="stok">Urut: Stok Terbanyak</option>
                        </select>
                        <div class="view-toggle" role="group" aria-label="Mode tampilan">
                            <button type="button" class="view-btn active" data-view="grid">⊞ Kartu</button>
                            <button type="button" class="view-btn" data-view="table">☰ Tabel</button>
                        </div>
                    </div>
                </div>

                <div class="filter-chips" aria-label="Filter kategori">
                    <button type="button" class="chip active" data-filter="all">Semua Kategori</button>
                    <% for (String cat : filterCats) { %>
                        <button type="button" class="chip" data-filter="<%= cat %>"><%= cat %></button>
                    <% } %>
                </div>

                <!-- Tampilan Kartu (Grid Visual dengan Cover Sesuai) -->
                <div id="gridView" data-view-key="perpus_buku_view">
                    <% if (list != null && !list.isEmpty()) { %>
                    <div class="books-grid">
                        <%
                            for (Buku b : list) {
                                String encodedKode = URLEncoder.encode(b.getKodeBuku(), "UTF-8");
                                String searchBlob = b.getKodeBuku() + " " + b.getJudul() + " " + b.getPengarang()
                                    + " " + b.getPenerbit() + " " + b.getKategori() + " " + b.getTahunTerbit();
                        %>
                        <article class="book-card"
                                 data-filter-item
                                 data-filter-group="<%= HtmlUtil.escape(b.getKategori()) %>"
                                 data-search-text="<%= HtmlUtil.escape(searchBlob) %>"
                                 data-sort-kode="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                 data-sort-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                 data-sort-tahun="<%= b.getTahunTerbit() %>"
                                 data-sort-stok="<%= b.getStok() %>">
                            <div class="book-cover-wrap"
                                 data-book-detail
                                 data-kode="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                 data-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                 data-pengarang="<%= HtmlUtil.escape(b.getPengarang()) %>"
                                 data-penerbit="<%= HtmlUtil.escape(b.getPenerbit()) %>"
                                 data-tahun="<%= b.getTahunTerbit() %>"
                                 data-kategori="<%= HtmlUtil.escape(b.getKategori()) %>"
                                 data-stok="<%= b.getStok() %>"
                                 data-gambar="<%= HtmlUtil.escape(b.getGambar()) %>">
                                <img src="<%= HtmlUtil.escape(b.getGambar()) %>" alt="Sampul <%= HtmlUtil.escape(b.getJudul()) %>">
                                <div class="book-cover-overlay">
                                    <div class="cover-top-badges">
                                        <span class="book-code-pill"><%= HtmlUtil.escape(b.getKodeBuku()) %></span>
                                        <span class="badge <%= b.getStok() > 0 ? "badge-green" : "badge-amber" %>"><%= b.getStok() %> eks</span>
                                    </div>
                                    <div class="cover-title-preview"><%= HtmlUtil.escape(b.getJudul()) %></div>
                                </div>
                            </div>
                            <div class="book-card-body">
                                <span class="badge badge-blue" style="align-self:flex-start;"><%= HtmlUtil.escape(b.getKategori()) %></span>
                                <h3 class="book-title"><%= HtmlUtil.escape(b.getJudul()) %></h3>
                                <div class="book-meta"><%= HtmlUtil.escape(b.getPengarang()) %></div>
                                <div class="book-meta"><%= HtmlUtil.escape(b.getPenerbit()) %> &bull; <%= b.getTahunTerbit() %></div>

                                <div class="book-quick-actions">
                                    <button type="button" class="btn btn-sm btn-secondary"
                                            data-book-reader
                                            data-kode="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                            data-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                            data-pengarang="<%= HtmlUtil.escape(b.getPengarang()) %>"
                                            data-penerbit="<%= HtmlUtil.escape(b.getPenerbit()) %>"
                                            data-tahun="<%= b.getTahunTerbit() %>"
                                            data-kategori="<%= HtmlUtil.escape(b.getKategori()) %>"
                                            data-stok="<%= b.getStok() %>"
                                            data-gambar="<%= HtmlUtil.escape(b.getGambar()) %>">📖 Baca</button>
                                    <% if (b.getStok() > 0) { %>
                                        <a href="peminjaman?action=new&kode=<%= encodedKode %>" class="btn btn-sm btn-primary">📥 Pinjam</a>
                                    <% } %>
                                </div>

                                <div class="book-card-footer">
                                    <a href="buku?action=edit&kode=<%= encodedKode %>" class="btn btn-sm btn-edit">Edit</a>
                                    <button type="button" class="btn btn-sm btn-danger"
                                            data-delete-trigger
                                            data-delete-id="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                            data-delete-label="<%= HtmlUtil.escape(b.getKodeBuku() + " - " + b.getJudul()) %>">Hapus</button>
                                </div>
                            </div>
                        </article>
                        <% } %>
                    </div>
                    <p id="clientEmptyHint" class="empty-state hidden">Tidak ada buku yang cocok dengan filter atau kata kunci Anda.</p>
                    <% } else { %>
                        <p class="empty-state">
                            <%= keyword.isEmpty() ? "Belum ada data buku." : "Data buku dengan kata kunci tersebut tidak ditemukan." %>
                        </p>
                    <% } %>
                </div>

                <!-- Tampilan Tabel -->
                <div id="tableView" class="table-wrap hidden">
                    <table>
                        <thead>
                            <tr>
                                <th>Sampul</th>
                                <th>Kode</th>
                                <th>Judul Buku</th>
                                <th>Pengarang</th>
                                <th>Tahun</th>
                                <th>Kategori</th>
                                <th>Stok</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (list != null && !list.isEmpty()) {
                                    for (Buku b : list) {
                                        String encodedKode = URLEncoder.encode(b.getKodeBuku(), "UTF-8");
                                        String searchBlob = b.getKodeBuku() + " " + b.getJudul() + " " + b.getPengarang()
                                            + " " + b.getPenerbit() + " " + b.getKategori() + " " + b.getTahunTerbit();
                            %>
                            <tr data-filter-item
                                data-filter-group="<%= HtmlUtil.escape(b.getKategori()) %>"
                                data-search-text="<%= HtmlUtil.escape(searchBlob) %>">
                                <td>
                                    <img class="table-thumb" src="<%= HtmlUtil.escape(b.getGambar()) %>"
                                         alt="Sampul <%= HtmlUtil.escape(b.getJudul()) %>"
                                         data-book-detail
                                         data-kode="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                         data-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                         data-pengarang="<%= HtmlUtil.escape(b.getPengarang()) %>"
                                         data-penerbit="<%= HtmlUtil.escape(b.getPenerbit()) %>"
                                         data-tahun="<%= b.getTahunTerbit() %>"
                                         data-kategori="<%= HtmlUtil.escape(b.getKategori()) %>"
                                         data-stok="<%= b.getStok() %>"
                                         data-gambar="<%= HtmlUtil.escape(b.getGambar()) %>">
                                </td>
                                <td><strong><%= HtmlUtil.escape(b.getKodeBuku()) %></strong></td>
                                <td>
                                    <strong><%= HtmlUtil.escape(b.getJudul()) %></strong>
                                    <div style="font-size:12px; color:var(--text-muted);"><%= HtmlUtil.escape(b.getPenerbit()) %></div>
                                </td>
                                <td><%= HtmlUtil.escape(b.getPengarang()) %></td>
                                <td><%= b.getTahunTerbit() %></td>
                                <td><span class="badge badge-blue"><%= HtmlUtil.escape(b.getKategori()) %></span></td>
                                <td>
                                    <span class="badge <%= b.getStok() > 0 ? "badge-green" : "badge-amber" %>">
                                        <%= b.getStok() %> eks
                                    </span>
                                </td>
                                <td>
                                    <div class="actions">
                                        <button type="button" class="btn btn-sm btn-secondary"
                                                data-book-reader
                                                data-kode="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                                data-judul="<%= HtmlUtil.escape(b.getJudul()) %>"
                                                data-pengarang="<%= HtmlUtil.escape(b.getPengarang()) %>"
                                                data-penerbit="<%= HtmlUtil.escape(b.getPenerbit()) %>"
                                                data-tahun="<%= b.getTahunTerbit() %>"
                                                data-kategori="<%= HtmlUtil.escape(b.getKategori()) %>"
                                                data-stok="<%= b.getStok() %>"
                                                data-gambar="<%= HtmlUtil.escape(b.getGambar()) %>">📖 Baca</button>
                                        <% if (b.getStok() > 0) { %>
                                            <a href="peminjaman?action=new&kode=<%= encodedKode %>" class="btn btn-sm btn-primary">Pinjam</a>
                                        <% } %>
                                        <a href="buku?action=edit&kode=<%= encodedKode %>" class="btn btn-sm btn-edit">Edit</a>
                                        <button type="button" class="btn btn-sm btn-danger"
                                                data-delete-trigger
                                                data-delete-id="<%= HtmlUtil.escape(b.getKodeBuku()) %>"
                                                data-delete-label="<%= HtmlUtil.escape(b.getKodeBuku() + " - " + b.getJudul()) %>">Hapus</button>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="8" class="empty-state">Belum ada data buku.</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>

        <!-- Modal Detail Buku -->
        <div id="bookDetailModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="detailJudul">
            <div class="modal-box">
                <div class="modal-detail-grid">
                    <div class="modal-cover-col">
                        <img id="detailCover" src="assets/images/cover-teknologi.jpg" alt="Sampul Buku">
                    </div>
                    <div class="modal-body">
                        <button type="button" class="modal-close-btn" data-close-modal aria-label="Tutup">&times;</button>
                        <span id="detailKategori" class="badge badge-blue">Kategori</span>
                        <h2 id="detailJudul" style="margin:10px 0 4px; font-size:21px;">Judul Buku</h2>
                        <dl class="detail-list">
                            <dt>Kode Buku</dt><dd id="detailKode">-</dd>
                            <dt>Pengarang</dt><dd id="detailPengarang">-</dd>
                            <dt>Penerbit</dt><dd id="detailPenerbit">-</dd>
                            <dt>Tahun</dt><dd id="detailTahun">-</dd>
                            <dt>Ketersediaan</dt><dd id="detailStok">-</dd>
                        </dl>
                        <div style="display:flex; gap:8px; flex-wrap:wrap;">
                            <button type="button" id="detailOpenReader" class="btn btn-secondary btn-sm">📖 Baca Cuplikan</button>
                            <a id="detailBorrowLink" href="peminjaman?action=new" class="btn btn-primary btn-sm">📥 Pinjam Buku</a>
                            <a id="detailEditLink" href="buku" class="btn btn-edit btn-sm">✏️ Edit</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Pembaca Cuplikan Halaman Buku -->
        <div id="bookReaderModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="readerTitle">
            <div class="modal-box modal-reader">
                <div class="reader-header">
                    <div class="reader-header-meta">
                        <img id="readerCover" class="reader-mini-cover" src="assets/images/cover-teknologi.jpg" alt="Sampul">
                        <div style="min-width:0;">
                            <strong id="readerTitle" style="display:block; font-size:16px;">Judul Buku</strong>
                            <span id="readerSub" style="font-size:12.5px; color:#cbd5e1;">Pengarang &bull; Kategori</span>
                        </div>
                    </div>
                    <div style="display:flex; align-items:center; gap:6px;">
                        <button type="button" id="readerFontDec" class="btn btn-glass btn-sm" title="Perkecil huruf">A-</button>
                        <button type="button" id="readerFontInc" class="btn btn-glass btn-sm" title="Perbesar huruf">A+</button>
                        <button type="button" class="modal-close-btn" style="position:static; background:rgba(255,255,255,0.14); color:#fff;" data-close-modal aria-label="Tutup">&times;</button>
                    </div>
                </div>
                <div id="readerPaper" class="reader-paper">
                    <div id="readerPageTag" class="reader-page-tag">Bab 1 • Halaman 1</div>
                    <h3 id="readerChapter" class="reader-chapter">Judul Bab</h3>
                    <div id="readerBody" class="reader-text"></div>
                </div>
                <div class="reader-footer">
                    <div class="reader-nav-group">
                        <button type="button" id="readerPrev" class="btn btn-secondary btn-sm">&larr; Sebelumnya</button>
                        <span id="readerPageIndicator" class="reader-page-indicator">Halaman 1 / 3</span>
                        <button type="button" id="readerNext" class="btn btn-secondary btn-sm">Berikutnya &rarr;</button>
                    </div>
                    <div class="reader-nav-group">
                        <a id="readerBorrowLink" href="peminjaman?action=new" class="btn btn-primary btn-sm">📥 Pinjam Buku Ini</a>
                        <button type="button" class="btn btn-secondary btn-sm" data-close-modal>Tutup</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Konfirmasi Hapus -->
        <div id="deleteConfirmModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-label="Konfirmasi Hapus">
            <div class="modal-box modal-sm">
                <h2 style="margin:0 0 8px; font-size:20px;">🗑️ Hapus Data Buku?</h2>
                <p style="margin:0 0 18px; color:var(--text-muted); font-size:14px;">
                    Anda yakin ingin menghapus <strong id="deleteTargetLabel" style="color:var(--text);"></strong>?
                    Tindakan ini tidak dapat dibatalkan.
                </p>
                <form id="deleteConfirmForm" action="buku" method="post" style="display:flex; gap:10px; justify-content:flex-end;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" id="deleteTargetInput" name="kode" value="">
                    <button type="button" class="btn btn-secondary btn-sm" data-close-modal>Batal</button>
                    <button type="submit" class="btn btn-danger btn-sm">Ya, Hapus</button>
                </form>
            </div>
        </div>

        <script src="assets/app.js"></script>
    </body>
</html>
