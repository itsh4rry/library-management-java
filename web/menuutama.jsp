<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.net.URLEncoder, model.Buku, util.HtmlUtil" %>
<%
    int totalBuku = request.getAttribute("totalBuku") != null ? (Integer) request.getAttribute("totalBuku") : 0;
    int totalStok = request.getAttribute("totalStok") != null ? (Integer) request.getAttribute("totalStok") : 0;
    int totalAnggota = request.getAttribute("totalAnggota") != null ? (Integer) request.getAttribute("totalAnggota") : 0;
    int anggotaAktif = request.getAttribute("anggotaAktif") != null ? (Integer) request.getAttribute("anggotaAktif") : 0;
    int totalDipinjam = request.getAttribute("totalDipinjam") != null ? (Integer) request.getAttribute("totalDipinjam") : 0;
    List<Buku> featuredBooks = (List<Buku>) request.getAttribute("featuredBooks");
    Map<String, Integer> categoryCounts = (Map<String, Integer>) request.getAttribute("categoryCounts");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard - PerpusApp Sistem Informasi Perpustakaan</title>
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
                        <a href="dashboard" class="active">Dashboard</a>
                        <a href="buku">Data Buku</a>
                        <a href="anggota">Data Anggota</a>
                        <a href="peminjaman">Peminjaman</a>
                    </nav>
                    <button type="button" id="themeToggle" class="theme-toggle">🌙 Mode Gelap</button>
                </div>
            </div>
        </header>

        <main class="container">
            <% if (errorMessage != null) { %>
                <div class="alert alert-error" role="alert">
                    <span><%= HtmlUtil.escape(errorMessage) %></span>
                    <button type="button" class="alert-close" aria-label="Tutup">&times;</button>
                </div>
            <% } %>

            <!-- Hero Section dengan Gambar -->
            <section class="hero">
                <img class="hero-bg" src="assets/images/hero-library.jpg" alt="Interior Perpustakaan Modern">
                <div class="hero-overlay"></div>
                <div class="hero-content">
                    <span class="hero-badge">✨ Perpustakaan Digital Modern • JSP &amp; MySQL</span>
                    <h1>Kelola Katalog, Baca Cuplikan Halaman, &amp; Pinjam Buku dengan Mudah</h1>
                    <p>
                        Setiap buku dilengkapi sampul sesuai kategori, pratinjau isi halaman interaktif,
                        galeri fasilitas, video profil, serta sistem peminjaman &amp; pengembalian otomatis.
                    </p>
                    <div class="hero-actions">
                        <a href="buku" class="btn btn-primary">📖 Jelajahi Katalog Buku</a>
                        <a href="peminjaman?action=new" class="btn btn-glass">📥 Pinjam Buku Sekarang</a>
                        <a href="#video-profil" class="btn btn-glass">▶ Video Profil</a>
                    </div>
                </div>
            </section>

            <!-- Statistik Animasi -->
            <section class="stats-grid" aria-label="Ringkasan statistik perpustakaan">
                <div class="stat-card">
                    <div class="stat-icon blue">📚</div>
                    <div>
                        <div class="stat-label">Total Judul Buku</div>
                        <div class="stat-value" data-count-target="<%= totalBuku %>"><%= totalBuku %></div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon indigo">📦</div>
                    <div>
                        <div class="stat-label">Stok Tersedia</div>
                        <div class="stat-value" data-count-target="<%= totalStok %>"><%= totalStok %></div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon emerald">👥</div>
                    <div>
                        <div class="stat-label">Anggota Aktif (<%= totalAnggota %> total)</div>
                        <div class="stat-value" data-count-target="<%= anggotaAktif %>"><%= anggotaAktif %></div>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon amber">🔄</div>
                    <div>
                        <div class="stat-label">Sedang Dipinjam</div>
                        <div class="stat-value" data-count-target="<%= totalDipinjam %>"><%= totalDipinjam %></div>
                    </div>
                </div>
            </section>

            <!-- Panduan Singkat Cara Meminjam Buku -->
            <section class="card">
                <div class="section-header" style="margin-bottom:14px;">
                    <div>
                        <h2>📌 Bagaimana Cara Meminjam Buku?</h2>
                        <p class="subtitle">Ikuti 3 langkah cepat berikut untuk meminjam atau mengembalikan koleksi buku</p>
                    </div>
                    <a href="peminjaman" class="btn btn-primary btn-sm">Buka Menu Peminjaman &rarr;</a>
                </div>
                <div class="steps-guide">
                    <div class="step-pill-card">
                        <span class="step-num">1</span>
                        <div>
                            <strong>Baca Cuplikan &amp; Pilih Buku</strong>
                            <p>Klik tombol <strong>📖 Baca</strong> pada kartu buku untuk melihat cuplikan 3 halaman isinya, lalu klik <strong>📥 Pinjam</strong>.</p>
                        </div>
                    </div>
                    <div class="step-pill-card">
                        <span class="step-num">2</span>
                        <div>
                            <strong>Pilih Anggota Aktif &amp; Durasi</strong>
                            <p>Pilih nama anggota berstatus <strong>Aktif</strong> dan durasi pinjam (3 / 7 / 14 hari). Stok buku otomatis berkurang 1.</p>
                        </div>
                    </div>
                    <div class="step-pill-card">
                        <span class="step-num">3</span>
                        <div>
                            <strong>Kembalikan di Menu Peminjaman</strong>
                            <p>Buka tab <a href="peminjaman">Peminjaman</a> lalu klik <strong>✅ Kembalikan</strong> saat selesai — stok buku otomatis bertambah kembali.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Koleksi Buku Pilihan (Dengan Cover Sesuai + Baca Cuplikan + Pinjam) -->
            <section class="card">
                <div class="section-header">
                    <div>
                        <h2>📚 Koleksi Buku Pilihan &amp; Cuplikan Halaman</h2>
                        <p class="subtitle">Klik sampul untuk detail, klik <strong>📖 Baca</strong> untuk membaca cuplikan halaman, atau <strong>📥 Pinjam</strong></p>
                    </div>
                    <a href="buku" class="btn btn-secondary btn-sm">Lihat Semua Buku &rarr;</a>
                </div>

                <% if (featuredBooks != null && !featuredBooks.isEmpty()) { %>
                <div class="books-grid">
                    <%
                        for (Buku b : featuredBooks) {
                            String encodedKode = URLEncoder.encode(b.getKodeBuku(), "UTF-8");
                    %>
                    <article class="book-card">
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
                            <div class="book-meta"><%= HtmlUtil.escape(b.getPengarang()) %> &bull; <%= b.getTahunTerbit() %></div>
                            <div class="book-card-footer">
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
                                <% } else { %>
                                    <span class="badge badge-amber">Habis</span>
                                <% } %>
                            </div>
                        </div>
                    </article>
                    <% } %>
                </div>
                <% } else { %>
                    <p class="empty-state">Belum ada koleksi buku. Tambahkan buku pertama Anda!</p>
                <% } %>
            </section>

            <!-- Video Profil Interaktif & Distribusi Kategori -->
            <section id="video-profil" class="media-analytics-grid">
                <div class="card" style="margin-bottom:0;">
                    <div class="section-header">
                        <div>
                            <h2>🎬 Video Profil Perpustakaan</h2>
                            <p class="subtitle">Putar video interaktif atau klik bab di bawah untuk melompat ke bagian tertentu</p>
                        </div>
                        <button type="button" id="openVideoModal" class="btn btn-sm btn-secondary">⛶ Mode Bioskop</button>
                    </div>

                    <div class="video-wrapper">
                        <video id="libraryVideo" controls playsinline preload="metadata" poster="assets/images/hero-library.jpg">
                            <source src="assets/media/library-tour.mp4" type="video/mp4">
                            Browser Anda tidak mendukung pemutar video HTML5.
                        </video>
                    </div>

                    <div class="video-controls-bar">
                        <div class="chapter-pills">
                            <button type="button" class="chapter-btn active" data-seek="0">00:00 Profil</button>
                            <button type="button" class="chapter-btn" data-seek="4">00:04 Katalog Buku</button>
                            <button type="button" class="chapter-btn" data-seek="8">00:08 Layanan Anggota</button>
                        </div>
                        <label style="font-size:12.5px; color:var(--text-muted); display:flex; align-items:center; gap:6px;">
                            Kecepatan:
                            <select id="videoSpeed" class="speed-select" aria-label="Kecepatan putar video">
                                <option value="0.75">0.75x</option>
                                <option value="1" selected>1x</option>
                                <option value="1.25">1.25x</option>
                                <option value="1.5">1.5x</option>
                            </select>
                        </label>
                    </div>
                </div>

                <div class="card" style="margin-bottom:0; display:flex; flex-direction:column;">
                    <div class="section-header">
                        <div>
                            <h2>📊 Sebaran Kategori Buku</h2>
                            <p class="subtitle">Proporsi koleksi berdasarkan kategori</p>
                        </div>
                    </div>

                    <div class="category-bars">
                        <%
                            if (categoryCounts != null && !categoryCounts.isEmpty()) {
                                int maxCount = 1;
                                for (int v : categoryCounts.values()) {
                                    if (v > maxCount) maxCount = v;
                                }
                                for (Map.Entry<String, Integer> entry : categoryCounts.entrySet()) {
                                    int pct = (int) Math.round((entry.getValue() * 100.0) / maxCount);
                        %>
                        <div>
                            <div class="cat-row-top">
                                <span><%= HtmlUtil.escape(entry.getKey()) %></span>
                                <span style="color:var(--text-muted);"><%= entry.getValue() %> judul</span>
                            </div>
                            <div class="cat-track">
                                <div class="cat-fill" data-percent="<%= pct %>"></div>
                            </div>
                        </div>
                        <%
                                }
                            } else {
                        %>
                        <p class="empty-state">Belum ada data kategori buku.</p>
                        <% } %>
                    </div>

                    <div style="margin-top:auto; padding-top:20px; display:grid; grid-template-columns:1fr 1fr; gap:10px;">
                        <a href="buku" class="btn btn-primary btn-sm">Kelola Buku &rarr;</a>
                        <a href="peminjaman" class="btn btn-secondary btn-sm">Peminjaman &rarr;</a>
                    </div>
                </div>
            </section>

            <!-- Galeri Fasilitas Perpustakaan (Lightbox Interaktif) -->
            <section class="card">
                <div class="section-header">
                    <div>
                        <h2>🖼️ Galeri Fasilitas Perpustakaan</h2>
                        <p class="subtitle">Klik gambar untuk memperbesar dalam mode Lightbox (gunakan panah &larr; / &rarr; atau Esc)</p>
                    </div>
                </div>
                <div class="gallery-grid">
                    <div class="gallery-item" data-full="assets/images/hero-library.jpg" data-caption="Aula Utama Perpustakaan — Rak buku bertingkat dengan pencahayaan hangat dan nyaman">
                        <img src="assets/images/hero-library.jpg" alt="Aula Utama Perpustakaan">
                        <div class="gallery-caption">
                            <strong>Aula Utama Perpustakaan</strong>
                            <span>Koleksi ribuan buku lintas disiplin ilmu</span>
                        </div>
                    </div>
                    <div class="gallery-item" data-full="assets/images/gallery-archive.jpg" data-caption="Area Katalog Digital — Pencarian koleksi cepat menggunakan kios pencarian mandiri">
                        <img src="assets/images/gallery-archive.jpg" alt="Area Katalog Digital">
                        <div class="gallery-caption">
                            <strong>Kios Katalog Digital</strong>
                            <span>Akses pencarian buku &amp; cek ketersediaan stok</span>
                        </div>
                    </div>
                    <div class="gallery-item" data-full="assets/images/gallery-reading.jpg" data-caption="Ruang Baca &amp; Kolaborasi — Lingkungan tenang dengan meja belajar modern dan Wi-Fi cepat">
                        <img src="assets/images/gallery-reading.jpg" alt="Ruang Baca Modern">
                        <div class="gallery-caption">
                            <strong>Ruang Baca Modern</strong>
                            <span>Area studi nyaman bagi seluruh anggota aktif</span>
                        </div>
                    </div>
                </div>
            </section>
        </main>

        <!-- Modal Detail Cepat Buku -->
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

        <!-- Modal Pembaca Cuplikan Halaman Buku Interaktif -->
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

        <!-- Modal Mode Bioskop Video -->
        <div id="videoTheaterModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-label="Mode Bioskop Video Profil">
            <div class="modal-box modal-video">
                <div style="display:flex; justify-content:space-between; align-items:center; padding:14px 18px; color:#fff; border-bottom:1px solid rgba(255,255,255,0.12);">
                    <strong>🎬 Video Profil PerpusApp — Mode Bioskop</strong>
                    <button type="button" class="modal-close-btn" style="position:static; background:rgba(255,255,255,0.12); color:#fff;" data-close-modal aria-label="Tutup">&times;</button>
                </div>
                <video id="theaterVideo" controls playsinline style="width:100%; display:block; max-height:76vh;" poster="assets/images/hero-library.jpg">
                    <source src="assets/media/library-tour.mp4" type="video/mp4">
                </video>
            </div>
        </div>

        <!-- Lightbox Galeri Foto -->
        <div id="galleryLightbox" class="modal-backdrop" role="dialog" aria-modal="true" aria-label="Pratinjau Galeri">
            <div class="lightbox-content">
                <img id="lightboxImg" src="assets/images/hero-library.jpg" alt="Pratinjau Galeri">
                <div id="lightboxCaption" class="lightbox-caption"></div>
                <div class="lightbox-nav">
                    <button type="button" id="lightboxPrev" class="btn btn-glass btn-sm">&larr; Sebelumnya</button>
                    <button type="button" class="btn btn-glass btn-sm" data-close-modal>Tutup (Esc)</button>
                    <button type="button" id="lightboxNext" class="btn btn-glass btn-sm">Berikutnya &rarr;</button>
                </div>
            </div>
        </div>

        <script src="assets/app.js"></script>
    </body>
</html>
