<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, model.Peminjaman, util.HtmlUtil" %>
<%
    List<Peminjaman> list = (List<Peminjaman>) request.getAttribute("data");
    int totalDipinjam = request.getAttribute("totalDipinjam") != null ? (Integer) request.getAttribute("totalDipinjam") : 0;
    String keyword = request.getAttribute("keyword") != null ? (String) request.getAttribute("keyword") : "";
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Peminjaman Buku - PerpusApp</title>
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

        <main class="container">
            <!-- Panduan Cara Meminjam Buku -->
            <section class="card">
                <div class="section-header" style="margin-bottom:14px;">
                    <div>
                        <h2>📌 Cara Meminjam &amp; Mengembalikan Buku</h2>
                        <p class="subtitle">Alur peminjaman otomatis terhubung dengan stok buku &amp; status keanggotaan</p>
                    </div>
                    <span class="badge badge-amber" style="font-size:13px; padding:6px 12px;">
                        Sedang Dipinjam: <%= totalDipinjam %> buku
                    </span>
                </div>
                <div class="steps-guide">
                    <div class="step-pill-card">
                        <span class="step-num">1</span>
                        <div>
                            <strong>Pilih Buku yang Tersedia</strong>
                            <p>Buka <a href="buku">Data Buku</a> lalu klik tombol <em>Pinjam</em> pada buku yang stoknya &gt; 0, atau klik <em>+ Pinjam Buku Baru</em> di bawah.</p>
                        </div>
                    </div>
                    <div class="step-pill-card">
                        <span class="step-num">2</span>
                        <div>
                            <strong>Pilih Anggota Aktif &amp; Durasi</strong>
                            <p>Pilih anggota berstatus <strong>Aktif</strong>, tentukan tanggal kembali (mis. 7 hari), lalu simpan. Stok buku otomatis berkurang 1.</p>
                        </div>
                    </div>
                    <div class="step-pill-card">
                        <span class="step-num">3</span>
                        <div>
                            <strong>Pengembalian 1 Klik</strong>
                            <p>Saat buku dikembalikan, klik tombol <strong>Kembalikan</strong> di tabel transaksi. Status menjadi <em>Dikembalikan</em> &amp; stok otomatis bertambah +1.</p>
                        </div>
                    </div>
                </div>
            </section>

            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>🔄 Transaksi Peminjaman Buku</h1>
                        <p class="subtitle">Pantau peminjaman aktif, batas tanggal kembali, dan proses pengembalian</p>
                    </div>
                    <a href="peminjaman?action=new" class="btn btn-primary">+ Pinjam Buku Baru</a>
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
                    <form class="search-form" action="peminjaman" method="get">
                        <input id="liveFilterInput" type="text" name="q" value="<%= HtmlUtil.escape(keyword) %>"
                               placeholder="Cari kode buku, judul, nama anggota, atau status...">
                        <button type="submit" class="btn btn-secondary">Cari</button>
                        <% if (!keyword.isEmpty()) { %>
                            <a href="peminjaman" class="btn btn-secondary">Reset</a>
                        <% } %>
                    </form>
                </div>

                <div class="filter-chips" aria-label="Filter status peminjaman">
                    <button type="button" class="chip active" data-filter="all">Semua Transaksi</button>
                    <button type="button" class="chip" data-filter="Dipinjam">Sedang Dipinjam</button>
                    <button type="button" class="chip" data-filter="Dikembalikan">Sudah Dikembalikan</button>
                </div>

                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Buku</th>
                                <th>Peminjam</th>
                                <th>Tgl Pinjam</th>
                                <th>Batas Kembali</th>
                                <th>Status</th>
                                <th>Catatan</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (list != null && !list.isEmpty()) {
                                    for (Peminjaman p : list) {
                                        boolean isDipinjam = "Dipinjam".equals(p.getStatus());
                                        String searchBlob = p.getKodeBuku() + " " + p.getJudulBuku() + " "
                                            + p.getIdAnggota() + " " + p.getNamaAnggota() + " " + p.getStatus();
                            %>
                            <tr data-filter-item
                                data-filter-group="<%= HtmlUtil.escape(p.getStatus()) %>"
                                data-search-text="<%= HtmlUtil.escape(searchBlob) %>">
                                <td><strong>#<%= p.getIdPinjam() %></strong></td>
                                <td>
                                    <div style="display:flex; align-items:center; gap:10px;">
                                        <img class="table-thumb" src="<%= HtmlUtil.escape(p.getGambarBuku()) %>"
                                             alt="Sampul <%= HtmlUtil.escape(p.getJudulBuku()) %>" style="cursor:default;">
                                        <div>
                                            <strong><%= HtmlUtil.escape(p.getJudulBuku()) %></strong>
                                            <div style="font-size:12px; color:var(--text-muted);">
                                                <%= HtmlUtil.escape(p.getKodeBuku()) %> &bull; <%= HtmlUtil.escape(p.getKategoriBuku()) %>
                                            </div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <strong><%= HtmlUtil.escape(p.getNamaAnggota()) %></strong>
                                    <div style="font-size:12px; color:var(--text-muted);"><%= HtmlUtil.escape(p.getIdAnggota()) %></div>
                                </td>
                                <td><%= HtmlUtil.escape(p.getTanggalPinjam()) %></td>
                                <td>
                                    <%= HtmlUtil.escape(p.getTanggalKembali()) %>
                                    <% if (!isDipinjam && !p.getTanggalDikembalikan().isEmpty()) { %>
                                        <div style="font-size:11.5px; color:var(--success);">Kembali: <%= HtmlUtil.escape(p.getTanggalDikembalikan()) %></div>
                                    <% } %>
                                </td>
                                <td>
                                    <span class="badge <%= isDipinjam ? "badge-amber" : "badge-green" %>">
                                        <%= HtmlUtil.escape(p.getStatus()) %>
                                    </span>
                                </td>
                                <td style="max-width:200px; font-size:13px; color:var(--text-muted);">
                                    <%= p.getCatatan().isEmpty() ? "-" : HtmlUtil.escape(p.getCatatan()) %>
                                </td>
                                <td>
                                    <div class="actions">
                                        <% if (isDipinjam) { %>
                                            <form action="peminjaman" method="post" style="margin:0;">
                                                <input type="hidden" name="action" value="return">
                                                <input type="hidden" name="id" value="<%= p.getIdPinjam() %>">
                                                <button type="submit" class="btn btn-sm btn-primary">✅ Kembalikan</button>
                                            </form>
                                        <% } %>
                                        <button type="button" class="btn btn-sm btn-danger"
                                                data-delete-trigger
                                                data-delete-id="<%= p.getIdPinjam() %>"
                                                data-delete-label="Transaksi #<%= p.getIdPinjam() %> (<%= HtmlUtil.escape(p.getJudulBuku()) %>)">Hapus</button>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="8" class="empty-state">Belum ada transaksi peminjaman buku.</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>

        <!-- Modal Konfirmasi Hapus Transaksi -->
        <div id="deleteConfirmModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-label="Konfirmasi Hapus">
            <div class="modal-box modal-sm">
                <h2 style="margin:0 0 8px; font-size:20px;">🗑️ Hapus Riwayat Peminjaman?</h2>
                <p style="margin:0 0 18px; color:var(--text-muted); font-size:14px;">
                    Anda yakin ingin menghapus <strong id="deleteTargetLabel" style="color:var(--text);"></strong>?
                    Jika status masih Dipinjam, stok buku akan otomatis dikembalikan.
                </p>
                <form id="deleteConfirmForm" action="peminjaman" method="post" style="display:flex; gap:10px; justify-content:flex-end;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" id="deleteTargetInput" name="id" value="">
                    <button type="button" class="btn btn-secondary btn-sm" data-close-modal>Batal</button>
                    <button type="submit" class="btn btn-danger btn-sm">Ya, Hapus</button>
                </form>
            </div>
        </div>

        <script src="assets/app.js"></script>
    </body>
</html>
