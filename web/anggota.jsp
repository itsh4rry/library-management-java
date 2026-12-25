<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.net.URLEncoder, model.Anggota, util.HtmlUtil" %>
<%
    List<Anggota> list = (List<Anggota>) request.getAttribute("data");
    String keyword = request.getAttribute("keyword") != null ? (String) request.getAttribute("keyword") : "";
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Data Anggota - PerpusApp</title>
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

        <main class="container">
            <div class="card">
                <div class="page-header">
                    <div>
                        <h1>👥 Master Data Anggota</h1>
                        <p class="subtitle">Kelola anggota perpustakaan — filter status, kartu anggota digital, dan pencarian instan</p>
                    </div>
                    <a href="anggota?action=new" class="btn btn-primary">+ Tambah Anggota</a>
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
                    <form class="search-form" action="anggota" method="get">
                        <input id="liveFilterInput" type="text" name="q" value="<%= HtmlUtil.escape(keyword) %>"
                               placeholder="Ketik untuk filter cepat atau tekan Cari (ID, nama, telepon, alamat)...">
                        <button type="submit" class="btn btn-secondary">Cari</button>
                        <% if (!keyword.isEmpty()) { %>
                            <a href="anggota" class="btn btn-secondary">Reset</a>
                        <% } %>
                    </form>

                    <div class="toolbar-controls">
                        <div class="view-toggle" role="group" aria-label="Mode tampilan">
                            <button type="button" class="view-btn active" data-view="grid">⊞ Kartu</button>
                            <button type="button" class="view-btn" data-view="table">☰ Tabel</button>
                        </div>
                    </div>
                </div>

                <div class="filter-chips" aria-label="Filter status anggota">
                    <button type="button" class="chip active" data-filter="all">Semua Status</button>
                    <button type="button" class="chip" data-filter="Aktif">Aktif</button>
                    <button type="button" class="chip" data-filter="Nonaktif">Nonaktif</button>
                </div>

                <!-- Tampilan Kartu Anggota -->
                <div id="gridView" data-view-key="perpus_anggota_view">
                    <% if (list != null && !list.isEmpty()) { %>
                    <div class="members-grid">
                        <%
                            for (Anggota a : list) {
                                String encodedId = URLEncoder.encode(a.getIdAnggota(), "UTF-8");
                                String jkLabel = "L".equals(a.getJk()) ? "Laki-laki" : "Perempuan";
                                String[] parts = a.getNama().trim().split("\\s+");
                                String initials = parts.length >= 2
                                    ? ("" + parts[0].charAt(0) + parts[1].charAt(0)).toUpperCase()
                                    : (a.getNama().length() >= 2 ? a.getNama().substring(0, 2).toUpperCase() : a.getNama().toUpperCase());
                                String searchBlob = a.getIdAnggota() + " " + a.getNama() + " " + a.getNoTelp()
                                    + " " + a.getAlamat() + " " + a.getStatus();
                        %>
                        <article class="member-card"
                                 data-filter-item
                                 data-filter-group="<%= HtmlUtil.escape(a.getStatus()) %>"
                                 data-search-text="<%= HtmlUtil.escape(searchBlob) %>">
                            <div class="member-top">
                                <div class="avatar <%= "P".equals(a.getJk()) ? "female" : "" %>"><%= HtmlUtil.escape(initials) %></div>
                                <div style="min-width:0; flex:1;">
                                    <div style="display:flex; align-items:center; justify-content:space-between; gap:8px;">
                                        <strong style="font-size:15.5px;"><%= HtmlUtil.escape(a.getNama()) %></strong>
                                        <span class="badge <%= "Aktif".equals(a.getStatus()) ? "badge-green" : "badge-gray" %>">
                                            <%= HtmlUtil.escape(a.getStatus()) %>
                                        </span>
                                    </div>
                                    <div style="font-size:12.5px; color:var(--text-muted);">
                                        <%= HtmlUtil.escape(a.getIdAnggota()) %> &bull; <%= jkLabel %>
                                    </div>
                                </div>
                            </div>
                            <div class="member-info-list">
                                <div>📞 <%= HtmlUtil.escape(a.getNoTelp()) %></div>
                                <div>📍 <%= HtmlUtil.escape(a.getAlamat()) %></div>
                            </div>
                            <div class="actions" style="margin-top:auto; padding-top:12px; border-top:1px solid var(--border);">
                                <button type="button" class="btn btn-sm btn-secondary"
                                        data-member-detail
                                        data-id="<%= HtmlUtil.escape(a.getIdAnggota()) %>"
                                        data-nama="<%= HtmlUtil.escape(a.getNama()) %>"
                                        data-jk="<%= jkLabel %>"
                                        data-telp="<%= HtmlUtil.escape(a.getNoTelp()) %>"
                                        data-alamat="<%= HtmlUtil.escape(a.getAlamat()) %>"
                                        data-status="<%= HtmlUtil.escape(a.getStatus()) %>">🪪 Kartu</button>
                                <a href="anggota?action=edit&id=<%= encodedId %>" class="btn btn-sm btn-edit">Edit</a>
                                <button type="button" class="btn btn-sm btn-danger"
                                        data-delete-trigger
                                        data-delete-id="<%= HtmlUtil.escape(a.getIdAnggota()) %>"
                                        data-delete-label="<%= HtmlUtil.escape(a.getIdAnggota() + " - " + a.getNama()) %>">Hapus</button>
                            </div>
                        </article>
                        <% } %>
                    </div>
                    <p id="clientEmptyHint" class="empty-state hidden">Tidak ada anggota yang cocok dengan filter atau kata kunci Anda.</p>
                    <% } else { %>
                        <p class="empty-state">
                            <%= keyword.isEmpty() ? "Belum ada data anggota." : "Data anggota dengan kata kunci tersebut tidak ditemukan." %>
                        </p>
                    <% } %>
                </div>

                <!-- Tampilan Tabel -->
                <div id="tableView" class="table-wrap hidden">
                    <table>
                        <thead>
                            <tr>
                                <th>ID Anggota</th>
                                <th>Nama</th>
                                <th>JK</th>
                                <th>No. Telepon</th>
                                <th>Alamat</th>
                                <th>Status</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (list != null && !list.isEmpty()) {
                                    for (Anggota a : list) {
                                        String encodedId = URLEncoder.encode(a.getIdAnggota(), "UTF-8");
                                        String jkLabel = "L".equals(a.getJk()) ? "Laki-laki" : "Perempuan";
                                        String searchBlob = a.getIdAnggota() + " " + a.getNama() + " " + a.getNoTelp()
                                            + " " + a.getAlamat() + " " + a.getStatus();
                            %>
                            <tr data-filter-item
                                data-filter-group="<%= HtmlUtil.escape(a.getStatus()) %>"
                                data-search-text="<%= HtmlUtil.escape(searchBlob) %>">
                                <td><strong><%= HtmlUtil.escape(a.getIdAnggota()) %></strong></td>
                                <td><%= HtmlUtil.escape(a.getNama()) %></td>
                                <td><%= jkLabel %></td>
                                <td><%= HtmlUtil.escape(a.getNoTelp()) %></td>
                                <td><%= HtmlUtil.escape(a.getAlamat()) %></td>
                                <td>
                                    <span class="badge <%= "Aktif".equals(a.getStatus()) ? "badge-green" : "badge-gray" %>">
                                        <%= HtmlUtil.escape(a.getStatus()) %>
                                    </span>
                                </td>
                                <td>
                                    <div class="actions">
                                        <button type="button" class="btn btn-sm btn-secondary"
                                                data-member-detail
                                                data-id="<%= HtmlUtil.escape(a.getIdAnggota()) %>"
                                                data-nama="<%= HtmlUtil.escape(a.getNama()) %>"
                                                data-jk="<%= jkLabel %>"
                                                data-telp="<%= HtmlUtil.escape(a.getNoTelp()) %>"
                                                data-alamat="<%= HtmlUtil.escape(a.getAlamat()) %>"
                                                data-status="<%= HtmlUtil.escape(a.getStatus()) %>">Kartu</button>
                                        <a href="anggota?action=edit&id=<%= encodedId %>" class="btn btn-sm btn-edit">Edit</a>
                                        <button type="button" class="btn btn-sm btn-danger"
                                                data-delete-trigger
                                                data-delete-id="<%= HtmlUtil.escape(a.getIdAnggota()) %>"
                                                data-delete-label="<%= HtmlUtil.escape(a.getIdAnggota() + " - " + a.getNama()) %>">Hapus</button>
                                    </div>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="7" class="empty-state">Belum ada data anggota.</td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>

        <!-- Modal Kartu Anggota Digital -->
        <div id="memberCardModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="cardNama">
            <div class="modal-box" style="max-width:500px;">
                <div class="id-card-banner">
                    <div>
                        <div style="font-size:11px; letter-spacing:0.08em; text-transform:uppercase; opacity:0.8;">Kartu Anggota Digital</div>
                        <strong style="font-size:19px;">PerpusApp Library</strong>
                    </div>
                    <span id="cardStatus" class="badge badge-green">Aktif</span>
                </div>
                <div class="modal-body">
                    <button type="button" class="modal-close-btn" data-close-modal aria-label="Tutup">&times;</button>
                    <h2 id="cardNama" style="margin:0 0 4px; font-size:21px;">Nama Anggota</h2>
                    <dl class="detail-list">
                        <dt>ID Anggota</dt><dd id="cardId">-</dd>
                        <dt>Jenis Kelamin</dt><dd id="cardJk">-</dd>
                        <dt>No. Telepon</dt><dd id="cardTelp">-</dd>
                        <dt>Alamat</dt><dd id="cardAlamat">-</dd>
                    </dl>
                    <div style="display:flex; gap:10px; flex-wrap:wrap;">
                        <a id="cardEditLink" href="anggota" class="btn btn-primary btn-sm">✏️ Edit Anggota</a>
                        <button type="button" class="btn btn-secondary btn-sm" onclick="window.print()">🖨️ Cetak</button>
                        <button type="button" class="btn btn-secondary btn-sm" data-close-modal>Tutup</button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Modal Konfirmasi Hapus -->
        <div id="deleteConfirmModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-label="Konfirmasi Hapus">
            <div class="modal-box modal-sm">
                <h2 style="margin:0 0 8px; font-size:20px;">🗑️ Hapus Data Anggota?</h2>
                <p style="margin:0 0 18px; color:var(--text-muted); font-size:14px;">
                    Anda yakin ingin menghapus <strong id="deleteTargetLabel" style="color:var(--text);"></strong>?
                    Tindakan ini tidak dapat dibatalkan.
                </p>
                <form id="deleteConfirmForm" action="anggota" method="post" style="display:flex; gap:10px; justify-content:flex-end;">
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
