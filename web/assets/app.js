(function () {
    "use strict";

    // Sample Book Pages Database (per book code & per category fallback)
    var BOOK_EXCERPTS = {
        "BK001": [
            {
                tag: "Bab 1 • Halaman 1 — Arsitektur Java Web",
                chapter: "Memahami Siklus Hidup JSP & Servlet",
                paragraphs: [
                    "JavaServer Pages (JSP) dan Jakarta Servlet merupakan fondasi utama pembangunan aplikasi web enterprise berbasis Java. Ketika browser mengirimkan permintaan HTTP ke Apache Tomcat, Servlet bertindak sebagai pengendali (Controller) yang memproses logika bisnis, mengambil data dari database, lalu meneruskannya ke halaman JSP sebagai tampilan (View).",
                    "Pemisahan tanggung jawab melalui pola MVC (Model–View–Controller) membuat kode jauh lebih terstruktur, mudah diuji, dan aman dari pencampuran kueri SQL secara langsung di halaman antarmuka."
                ],
                code: "protected void doGet(HttpServletRequest req, HttpServletResponse resp) {\n    List<Buku> daftar = bukuDAO.getAll(req.getParameter(\"q\"));\n    req.setAttribute(\"data\", daftar);\n    req.getRequestDispatcher(\"buku.jsp\").forward(req, resp);\n}"
            },
            {
                tag: "Bab 2 • Halaman 2 — Koneksi JDBC & MySQL",
                chapter: "Menghubungkan Aplikasi Web ke MySQL secara Aman",
                paragraphs: [
                    "Untuk menjaga keamanan aplikasi dari serangan SQL Injection, setiap operasi Create, Read, Update, dan Delete (CRUD) wajib menggunakan PreparedStatement alih-alih menggabungkan string kueri secara manual.",
                    "Selain itu, gunakan blok try-with-resources agar Connection, PreparedStatement, dan ResultSet selalu ditutup otomatis begitu operasi database selesai."
                ],
                quote: "Prinsip emas pengembangan web Java: validasi input di server, gunakan PreparedStatement, dan escape setiap output HTML sebelum ditampilkan ke pengguna."
            },
            {
                tag: "Bab 3 • Halaman 3 — Studi Kasus CRUD Lengkap",
                chapter: "Membangun Sistem Perpustakaan Siap Pakai",
                paragraphs: [
                    "Pada bab ini, seluruh komponen digabungkan menjadi aplikasi utuh: halaman katalog buku, manajemen anggota, hingga transaksi peminjaman yang menggunakan database transaction agar stok buku selalu sinkron dan konsisten.",
                    "Pembaca disarankan meminjam buku fisik ini untuk mempelajari latihan lengkap konfigurasi Tomcat 10, deployment WAR, serta teknik optimasi kueri indeks di MySQL."
                ]
            }
        ],
        "BK002": [
            {
                tag: "Bab 1 • Halaman 1 — Pengantar Basis Data Relasional",
                chapter: "Mengenal Strong Entity, Primary Key, dan Relasi",
                paragraphs: [
                    "Basis data relasional menyimpan informasi dalam bentuk tabel-tabel yang saling terhubung. Entitas kuat (Strong Entity) seperti tabel buku dan tabel anggota memiliki kunci utama (Primary Key) sendiri yang unik dan tidak bergantung pada entitas lain.",
                    "Perancangan skema yang baik dimulai dari identifikasi atribut wajib, penentuan tipe data yang efisien, serta penerapan normalisasi agar tidak terjadi duplikasi data."
                ],
                code: "CREATE TABLE buku (\n  kode_buku VARCHAR(15) PRIMARY KEY,\n  judul VARCHAR(150) NOT NULL,\n  stok INT NOT NULL DEFAULT 0\n) ENGINE=InnoDB;"
            },
            {
                tag: "Bab 2 • Halaman 2 — Manipulasi Data (DML)",
                chapter: "Menguasai SELECT, INSERT, UPDATE, dan DELETE",
                paragraphs: [
                    "Empat perintah inti SQL—INSERT, SELECT, UPDATE, dan DELETE—menjadi tulang punggung seluruh fitur CRUD pada sistem informasi modern. Penggunaan klausa WHERE yang presisi serta indeks pada kolom pencarian mempercepat waktu respons aplikasi.",
                    "Untuk transaksi kritis seperti peminjaman buku, gabungkan beberapa perintah SQL dalam satu transaksi ACID (BEGIN, COMMIT, ROLLBACK)."
                ],
                quote: "Integritas data bukan sekadar tambahan; ia adalah jaminan bahwa setiap angka stok dan catatan transaksi selalu dapat dipercaya."
            },
            {
                tag: "Bab 3 • Halaman 3 — JOIN & Agregasi Laporan",
                chapter: "Menyajikan Ringkasan Data untuk Dashboard",
                paragraphs: [
                    "Dengan perintah JOIN, kita dapat menggabungkan tabel peminjaman dengan tabel buku dan anggota dalam satu kueri rapi. Fungsi agregasi seperti COUNT() dan SUM() memungkinkan dashboard menampilkan total koleksi dan eksemplar secara instan."
                ]
            }
        ],
        "BK003": [
            {
                tag: "Bab 1 • Halaman 1 — Dasar Pemikiran Algoritmik",
                chapter: "Mengukur Efisiensi dengan Notasi Big-O",
                paragraphs: [
                    "Sebuah masalah komputasi dapat diselesaikan oleh banyak algoritma berbeda, namun hanya algoritma yang efisien yang tetap cepat ketika jumlah data tumbuh menjadi jutaan baris. Analisis kompleksitas waktu dan ruang membantu kita membandingkan pencarian linear O(n) dengan pencarian biner O(log n).",
                    "Pemilihan struktur data yang tepat—Array, Linked List, Stack, Queue, Hash Table, maupun Tree—sering kali menjadi kunci utama peningkatan performa program."
                ],
                code: "int binarySearch(int[] arr, int target) {\n    int lo = 0, hi = arr.length - 1;\n    while (lo <= hi) {\n        int mid = lo + (hi - lo) / 2;\n        if (arr[mid] == target) return mid;\n        if (arr[mid] < target) lo = mid + 1; else hi = mid - 1;\n    }\n    return -1;\n}"
            },
            {
                tag: "Bab 2 • Halaman 2 — Pohon & Graf",
                chapter: "Menjelajahi Binary Search Tree dan BFS/DFS",
                paragraphs: [
                    "Struktur data pohon (Tree) sangat ideal untuk memodelkan hierarki kategori buku maupun indeks B-Tree di dalam mesin database MySQL. Sementara itu, graf (Graph) digunakan untuk memodelkan jaringan rekomendasi bacaan dan rute terpendek."
                ],
                quote: "Program yang hebat lahir dari kombinasi struktur data yang tepat dan algoritma yang jernih."
            },
            {
                tag: "Bab 3 • Halaman 3 — Pengurutan & Pemrograman Dinamis",
                chapter: "Merge Sort, Quick Sort, dan Optimasi Masalah",
                paragraphs: [
                    "Teknik divide-and-conquer memecah persoalan besar menjadi sub-masalah kecil yang lebih sederhana. Melalui latihan bertahap di buku ini, pembaca akan memahami kapan memakai rekursi, memoization, hingga pendekatan greedy."
                ]
            }
        ],
        "BK004": [
            {
                tag: "Bab 1 • Halaman 1 — Sepuluh Murid Baru",
                chapter: "Pagi yang Menentukan di SD Muhammadiyah",
                paragraphs: [
                    "Pagi itu angin laut Belitong berembus pelan melewati dinding kayu sekolah yang mulai miring ditopang sebatang kayu tua. Bu Muslimah dan Pak Harfan berdiri cemas di depan pintu, menghitung satu per satu anak-anak yang datang mendaftar.",
                    "Sekolah terancam ditutup bila murid baru tak mencapai sepuluh orang. Namun di detik terakhir, seorang anak berlari penuh semangat melintasi halaman berpasir—menggenapkan jumlah murid sekaligus menyalakan harapan baru bagi sepuluh pemimpi kecil."
                ],
                quote: "Bermimpilah, karena Tuhan akan memeluk mimpi-mimpi itu."
            },
            {
                tag: "Bab 2 • Halaman 2 — Sahabat di Bawah Pohon Filicium",
                chapter: "Lintang, Ikal, dan Keajaiban Ilmu Pengetahuan",
                paragraphs: [
                    "Setiap pagi Lintang mengayuh sepeda puluhan kilometer melewati rawa dan jalan tanah hanya demi duduk di bangku kelas. Baginya, kapur tulis dan papan hitam adalah jendela menuju dunia luas yang tak terbatas oleh kemiskinan.",
                    "Di bawah rindangnya pohon filicium saat jam istirahat, mereka belajar bahwa persahabatan sejati dan rasa ingin tahu mampu melampaui segala keterbatasan."
                ]
            },
            {
                tag: "Bab 3 • Halaman 3 — Menaklukkan Karnaval & Cerdas Cermat",
                chapter: "Semangat Pantang Menyerah Laskar Pelangi",
                paragraphs: [
                    "Dengan kreativitas sederhana dari dedaunan dan buah-buahan hutan, anak-anak SD Muhammadiyah tampil memukau dalam karnaval 17 Agustus. Keberanian mereka membuktikan bahwa prestasi tidak selalu lahir dari fasilitas mewah, melainkan dari hati yang tak pernah padam."
                ]
            }
        ],
        "BK005": [
            {
                tag: "Bab 1 • Halaman 1 — Transformasi Digital Organisasi",
                chapter: "Peran Strategis Sistem Informasi di Era Modern",
                paragraphs: [
                    "Sistem Informasi bukan lagi sekadar alat pencatat administrasi, melainkan penggerak utama keunggulan kompetitif perusahaan. Organisasi yang mengintegrasikan data operasional secara real-time mampu mengambil keputusan lebih cepat, akurat, dan terukur.",
                    "Tiga dimensi utama yang selalu berjalan beriringan dalam implementasi sistem informasi adalah Organisasi, Manajemen, dan Teknologi."
                ],
                quote: "Investasi teknologi hanya menghasilkan nilai bisnis maksimal ketika diiringi pembenahan proses kerja dan budaya berbasis data."
            },
            {
                tag: "Bab 2 • Halaman 2 — Infrastruktur Data & Proses Bisnis",
                chapter: "Mengubah Data Transaksi Menjadi Keputusan",
                paragraphs: [
                    "Mulai dari Transaction Processing System (TPS) hingga Business Intelligence (BI), alur informasi yang rapi membantu pimpinan memantau performa layanan, mengidentifikasi tren pelanggan, dan menekan biaya operasional."
                ]
            },
            {
                tag: "Bab 3 • Halaman 3 — Tata Kelola & Keamanan Informasi",
                chapter: "Mengelola Risiko dan Keberlanjutan Sistem",
                paragraphs: [
                    "Bab penutup membahas pengendalian akses, pencadangan data berkala, etika privasi pengguna, serta tahapan SDLC untuk memastikan proyek perangkat lunak selesai tepat waktu sesuai kebutuhan klien."
                ]
            }
        ],
        "BK006": [
            {
                tag: "Bab 1 • Halaman 1 — Nusantara di Persimpangan Dunia",
                chapter: "Jalur Rempah dan Jaringan Maritim Awal",
                paragraphs: [
                    "Sejak berabad-abad silam, kepulauan Nusantara telah menjadi simpul penting perdagangan maritim dunia. Pelabuhan-pelabuhan pesisir dari Samudra Pasai, Malaka, Banten, hingga Makassar menjadi titik temu pedagang, ilmuwan, dan budaya dari berbagai penjuru benua.",
                    "Interaksi dagang dan diplomasi ini melahirkan dinamika sosial, aksara, hukum adat, serta arsitektur yang membentuk wajah Indonesia modern."
                ],
                quote: "Memahami sejarah adalah cara terbaik membaca masa kini dan menata arah masa depan bangsa."
            },
            {
                tag: "Bab 2 • Halaman 2 — Kebangkitan Kesadaran Nasional",
                chapter: "Dari Pergerakan Pelajar hingga Sumpah Pemuda",
                paragraphs: [
                    "Memasuki awal abad ke-20, munculnya surat kabar berbahasa Melayu dan organisasi pemuda menumbuhkan gagasan persatuan lintas daerah. Puncaknya terwujud dalam ikrar Sumpah Pemuda 1928 yang meneguhkan satu tanah air, satu bangsa, dan satu bahasa."
                ]
            },
            {
                tag: "Bab 3 • Halaman 3 — Proklamasi dan Pembangunan Republik",
                chapter: "Menjaga Kemerdekaan dan Integrasi Bangsa",
                paragraphs: [
                    "Bab ini mengulas dinamika pasca-Proklamasi 17 Agustus 1945, diplomasi internasional untuk pengakuan kedaulatan, hingga transformasi ekonomi dan pendidikan Indonesia dari masa ke masa."
                ]
            }
        ],
        "BK007": [
            {
                tag: "Bab 1 • Halaman 1 — Pesisir Samudra Kosmik",
                chapter: "Menatap Miliaran Galaksi dari Planet Biru",
                paragraphs: [
                    "Alam semesta terbentang jauh melampaui imajinasi sehari-hari kita. Bumi hanyalah sebuah titik biru pucat yang mengorbit satu bintang berukuran sedang di pinggiran Galaksi Bima Sakti—satu di antara ratusan miliar galaksi di kosmos.",
                    "Melalui teleskop modern dan metode ilmiah, umat manusia mulai menyusun kisah agung tentang kelahiran bintang, pembentukan planet, hingga asal-usul unsur kimia pembentuk kehidupan."
                ],
                quote: "Di suatu tempat di luar sana, sesuatu yang luar biasa sedang menunggu untuk diketahui."
            },
            {
                tag: "Bab 2 • Halaman 2 — Harmoni Hukum Fisika",
                chapter: "Gravitasi, Cahaya, dan Waktu",
                paragraphs: [
                    "Cahaya yang kita tangkap dari bintang jauh sesungguhnya adalah potret masa lalu. Mempelajari spektrum cahaya memungkinkan astronom mengetahui suhu, komposisi, dan kecepatan gerak benda langit yang jaraknya jutaan tahun cahaya."
                ]
            },
            {
                tag: "Bab 3 • Halaman 3 — Masa Depan Eksplorasi Antariksa",
                chapter: "Menjaga Bumi sebagai Rumah Bersama",
                paragraphs: [
                    "Eksplorasi planet Mars, satelit es Jupiter, dan eksoplanet tidak hanya memperluas cakrawala sains, tetapi juga mengingatkan kita betapa berharganya atmosfer dan ekosistem Bumi yang harus dijaga bersama."
                ]
            }
        ],
        "BK008": [
            {
                tag: "Bagian 1 • Halaman 1 — Panduan Penggunaan Ensiklopedia",
                chapter: "Indeks Tematik Ilmu Pengetahuan Modern",
                paragraphs: [
                    "Ensiklopedia ini disusun secara sistematis berdasarkan rumpun ilmu: Teknologi Informasi, Sains Alam, Ekonomi & Manajemen, Sosial Humaniora, serta Metodologi Riset. Setiap entri dilengkapi definisi ringkas, istilah kunci, dan referensi lanjutan.",
                    "Dirancang sebagai rujukan cepat bagi mahasiswa, peneliti, dan pembaca umum dalam menyusun karya tulis ilmiah maupun memahami konsep lintas disiplin."
                ],
                quote: "Referensi yang terpercaya adalah langkah pertama menuju karya ilmiah yang berkualitas."
            },
            {
                tag: "Bagian 2 • Halaman 2 — Glosarium Istilah Populer",
                chapter: "Teknologi, Data, dan Inovasi Global",
                paragraphs: [
                    "Memuat rangkuman padat mengenai Komputasi Awan (Cloud Computing), Kecerdasan Buatan (Artificial Intelligence), Basis Data Relasional, Energi Terbarukan, hingga Bioteknologi modern lengkap dengan contoh penerapannya."
                ]
            },
            {
                tag: "Bagian 3 • Halaman 3 — Pedoman Sitasi & Daftar Pustaka",
                chapter: "Standar Penulisan Akademik APA & IEEE",
                paragraphs: [
                    "Menyajikan panduan praktis penulisan kutipan langsung, parafrase yang etis, serta format daftar pustaka standar APA edisi ke-7 dan IEEE untuk keperluan tugas kuliah, skripsi, dan publikasi jurnal."
                ]
            }
        ]
    };

    var CATEGORY_FALLBACK_EXCERPTS = {
        "Teknologi": function (meta) {
            return [
                {
                    tag: "Bab 1 • Halaman 1 — Kategori Teknologi",
                    chapter: "Konsep Dasar & Arsitektur dalam " + meta.judul,
                    paragraphs: [
                        "Buku \"" + meta.judul + "\" karya " + meta.pengarang + " (" + meta.penerbit + ", " + meta.tahun + ") membahas prinsip rekayasa perangkat lunak modern mulai dari fondasi logika hingga implementasi praktis di dunia industri.",
                        "Pembahasan disusun bertahap agar pembaca mudah mempraktikkan setiap contoh kode, struktur data, dan pola perancangan sistem secara mandiri."
                    ],
                    code: "// Contoh Struktur Modul Utama\npublic class Aplikasi {\n    public static void main(String[] args) {\n        System.out.println(\"Belajar " + meta.judul + "\");\n    }\n}"
                },
                {
                    tag: "Bab 2 • Halaman 2 — Implementasi & Praktik Terbaik",
                    chapter: "Keamanan, Skalabilitas, dan Pemeliharaan Kode",
                    paragraphs: [
                        "Pada bagian kedua, penulis menguraikan standar penulisan kode yang bersih (clean code), pengujian unit, serta integrasi basis data yang aman dan tahan terhadap kesalahan input."
                    ],
                    quote: "Teknologi yang baik mempermudah pekerjaan manusia dengan desain yang sederhana, cepat, dan andal."
                },
                {
                    tag: "Bab 3 • Halaman 3 — Studi Kasus Proyek",
                    chapter: "Membangun Solusi Nyata dari Awal hingga Selesai",
                    paragraphs: [
                        "Di akhir buku, pembaca diajak menyelesaikan proyek terapan lengkap untuk mengasah pemahaman praktis. Pinjam buku ini untuk membaca bab latihan dan kunci pembahasannya."
                    ]
                }
            ];
        },
        "Fiksi": function (meta) {
            return [
                {
                    tag: "Bab 1 • Halaman 1 — Kategori Fiksi",
                    chapter: "Prolog: Awal Sebuah Perjalanan",
                    paragraphs: [
                        "Dalam \"" + meta.judul + "\", " + meta.pengarang + " mengajak pembaca menyelami dunia penuh warna, konflik batin, dan pertemuan tak terduga yang mengubah jalan hidup tokoh utamanya.",
                        "Setiap paragraf dirangkai dengan bahasa yang hangat dan imajinatif, membuat pembaca seolah hadir langsung di tengah latar cerita."
                    ],
                    quote: "Setiap cerita besar selalu dimulai dari satu langkah berani di persimpangan yang sunyi."
                },
                {
                    tag: "Bab 2 • Halaman 2 — Pertemuan & Konflik",
                    chapter: "Ujian Persahabatan dan Pilihan Hidup",
                    paragraphs: [
                        "Ketika situasi memaksa sang tokoh menentukan pilihan tersulit, nilai kejujuran, empati, dan keteguhan hati diuji hingga batasnya."
                    ]
                },
                {
                    tag: "Bab 3 • Halaman 3 — Cuplikan Klimaks",
                    chapter: "Harapan di Balik Awan Kelabu",
                    paragraphs: [
                        "Temukan kelanjutan kisah lengkap \"" + meta.judul + "\" dengan meminjam eksemplar resminya di perpustakaan kami."
                    ]
                }
            ];
        },
        "Bisnis": function (meta) {
            return [
                {
                    tag: "Bab 1 • Halaman 1 — Kategori Bisnis",
                    chapter: "Strategi & Inovasi Nilai dalam " + meta.judul,
                    paragraphs: [
                        "Karya " + meta.pengarang + " (" + meta.tahun + ") ini mengupas bagaimana organisasi modern merancang model bisnis berkelanjutan, memahami perilaku pasar, dan mengoptimalkan sumber daya.",
                        "Dilengkapi kerangka analisis praktis yang langsung dapat diterapkan pada UMKM maupun perusahaan berskala besar."
                    ],
                    quote: "Keunggulan kompetitif lahir dari kombinasi eksekusi yang disiplin dan kepekaan membaca kebutuhan pelanggan."
                },
                {
                    tag: "Bab 2 • Halaman 2 — Manajemen Operasional & Data",
                    chapter: "Mengukur Kinerja Secara Objektif",
                    paragraphs: [
                        "Membahas penyusunan KPI, manajemen risiko keuangan, serta pemanfaatan sistem informasi untuk mempercepat pengambilan keputusan strategis."
                    ]
                },
                {
                    tag: "Bab 3 • Halaman 3 — Studi Kasus Perusahaan",
                    chapter: "Pelajaran dari Transformasi Bisnis Nyata",
                    paragraphs: [
                        "Pinjam buku ini untuk mengakses studi kasus lengkap, lembar kerja perencanaan bisnis, dan evaluasi strategi jangka panjang."
                    ]
                }
            ];
        },
        "Sejarah": function (meta) {
            return [
                {
                    tag: "Bab 1 • Halaman 1 — Kategori Sejarah",
                    chapter: "Konteks Zaman dalam " + meta.judul,
                    paragraphs: [
                        "Ditulis oleh " + meta.pengarang + " dan diterbitkan oleh " + meta.penerbit + " (" + meta.tahun + "), buku ini menelusuri peristiwa-peristiwa kunci yang membentuk peradaban serta dinamika sosial politik masyarakat.",
                        "Penyajian kronologis yang jernih didukung sumber arsip primer sehingga pembaca memperoleh sudut pandang yang utuh dan berimbang."
                    ],
                    quote: "Sejarah adalah cermin pengalaman manusia agar generasi berikutnya melangkah lebih bijak."
                },
                {
                    tag: "Bab 2 • Halaman 2 — Tokoh & Perubahan Sosial",
                    chapter: "Jejak Gagasan yang Mengubah Arah Zaman",
                    paragraphs: [
                        "Mengulas peran penting tokoh masyarakat, jalur perdagangan, serta perubahan kebudayaan yang meninggalkan warisan hingga era kontemporer."
                    ]
                },
                {
                    tag: "Bab 3 • Halaman 3 — Refleksi Masa Kini",
                    chapter: "Memetik Pelajaran untuk Masa Depan",
                    paragraphs: [
                        "Baca selengkapnya bab kronologi, peta sejarah, dan analisis sumber dalam eksemplar lengkap yang tersedia di katalog perpustakaan."
                    ]
                }
            ];
        },
        "Sains": function (meta) {
            return [
                {
                    tag: "Bab 1 • Halaman 1 — Kategori Sains",
                    chapter: "Menyingkap Fenomena Alam melalui " + meta.judul,
                    paragraphs: [
                        "Melalui pendekatan populer dan ilmiah, " + meta.pengarang + " menjelaskan hukum-hukum alam semesta secara lugas sehingga mudah dipahami oleh pelajar maupun pembaca umum.",
                        "Setiap bab diawali pertanyaan rasa ingin tahu, dilanjutkan observasi, eksperimen, dan penjelasan ilmiah yang teruji."
                    ],
                    quote: "Sains bukan sekadar kumpulan fakta, melainkan cara berpikir kritis untuk memahami realitas."
                },
                {
                    tag: "Bab 2 • Halaman 2 — Eksperimen & Penemuan",
                    chapter: "Dari Laboratorium Menuju Kehidupan Sehari-hari",
                    paragraphs: [
                        "Menunjukkan bagaimana prinsip fisika, kimia, biologi, dan astronomi berperan langsung di balik teknologi modern yang kita gunakan setiap hari."
                    ]
                },
                {
                    tag: "Bab 3 • Halaman 3 — Cakrawala Riset Masa Depan",
                    chapter: "Tantangan Ilmiah Abad Ke-21",
                    paragraphs: [
                        "Pinjam buku ini untuk menjelajahi ilustrasi ilmiah lengkap, data observasi, dan daftar eksperimen menarik lainnya."
                    ]
                }
            ];
        },
        "Referensi": function (meta) {
            return [
                {
                    tag: "Bagian 1 • Halaman 1 — Kategori Referensi",
                    chapter: "Ikhtisar & Struktur Rujukan " + meta.judul,
                    paragraphs: [
                        "Disusun oleh " + meta.pengarang + " (" + meta.penerbit + ", " + meta.tahun + "), buku referensi ini menyajikan definisi terverifikasi, tabel ringkasan, dan panduan praktis untuk kebutuhan studi maupun penelitian.",
                        "Struktur indeks alfabetis dan tematik memudahkan pembaca menemukan informasi akurat dalam hitungan detik."
                    ],
                    quote: "Sumber rujukan yang sahih memperkuat argumen dan menjaga integritas setiap karya akademik."
                },
                {
                    tag: "Bagian 2 • Halaman 2 — Istilah Kunci & Konsep Inti",
                    chapter: "Ringkasan Materi Lintas Bidang",
                    paragraphs: [
                        "Berisi rangkuman konsep penting, perbandingan teori, serta contoh penerapan praktis yang sering muncul dalam perkuliahan dan ujian."
                    ]
                },
                {
                    tag: "Bagian 3 • Halaman 3 — Lampiran & Daftar Acuan",
                    chapter: "Panduan Penggunaan untuk Penulisan Ilmiah",
                    paragraphs: [
                        "Tersedia di koleksi perpustakaan untuk dibaca di tempat maupun dipinjam sesuai ketentuan keanggotaan aktif."
                    ]
                }
            ];
        }
    };

    function getPagesForBook(meta) {
        if (meta.kode && BOOK_EXCERPTS[meta.kode]) {
            return BOOK_EXCERPTS[meta.kode];
        }
        var builder = CATEGORY_FALLBACK_EXCERPTS[meta.kategori] || CATEGORY_FALLBACK_EXCERPTS["Referensi"];
        return builder(meta);
    }

    // 1. Dark / Light Theme Persistence
    function initTheme() {
        var saved = localStorage.getItem("perpus_theme");
        if (saved === "dark") {
            document.documentElement.setAttribute("data-theme", "dark");
        }
        var btn = document.getElementById("themeToggle");
        if (!btn) return;
        function syncLabel() {
            var isDark = document.documentElement.getAttribute("data-theme") === "dark";
            btn.textContent = isDark ? "☀️ Mode Terang" : "🌙 Mode Gelap";
        }
        syncLabel();
        btn.addEventListener("click", function () {
            var isDark = document.documentElement.getAttribute("data-theme") === "dark";
            if (isDark) {
                document.documentElement.removeAttribute("data-theme");
                localStorage.setItem("perpus_theme", "light");
            } else {
                document.documentElement.setAttribute("data-theme", "dark");
                localStorage.setItem("perpus_theme", "dark");
            }
            syncLabel();
        });
    }

    // 2. Animated Stat Counters & Category Progress Bars
    function initAnimations() {
        document.querySelectorAll("[data-count-target]").forEach(function (el) {
            var target = parseInt(el.getAttribute("data-count-target"), 10) || 0;
            if (target === 0) {
                el.textContent = "0";
                return;
            }
            var start = 0;
            var duration = 700;
            var startTime = null;
            function step(ts) {
                if (!startTime) startTime = ts;
                var progress = Math.min((ts - startTime) / duration, 1);
                var eased = 1 - Math.pow(1 - progress, 3);
                el.textContent = Math.round(start + (target - start) * eased);
                if (progress < 1) {
                    requestAnimationFrame(step);
                }
            }
            requestAnimationFrame(step);
        });

        setTimeout(function () {
            document.querySelectorAll(".cat-fill[data-percent]").forEach(function (bar) {
                bar.style.width = bar.getAttribute("data-percent") + "%";
            });
        }, 120);
    }

    // 3. Interactive Video Chapters, Speed, and Theater Modal
    function initVideoPlayer() {
        var video = document.getElementById("libraryVideo");
        if (!video) return;

        var chapters = document.querySelectorAll(".chapter-btn[data-seek]");
        chapters.forEach(function (btn) {
            btn.addEventListener("click", function () {
                var sec = parseFloat(btn.getAttribute("data-seek")) || 0;
                video.currentTime = sec;
                video.play().catch(function () {});
                chapters.forEach(function (b) { b.classList.remove("active"); });
                btn.classList.add("active");
            });
        });

        video.addEventListener("timeupdate", function () {
            var t = video.currentTime;
            var activeIdx = 0;
            chapters.forEach(function (btn, idx) {
                var sec = parseFloat(btn.getAttribute("data-seek")) || 0;
                if (t >= sec - 0.15) activeIdx = idx;
            });
            chapters.forEach(function (b, idx) {
                b.classList.toggle("active", idx === activeIdx);
            });
        });

        var speed = document.getElementById("videoSpeed");
        if (speed) {
            speed.addEventListener("change", function () {
                video.playbackRate = parseFloat(speed.value) || 1;
            });
        }

        var openTheater = document.getElementById("openVideoModal");
        var theaterModal = document.getElementById("videoTheaterModal");
        var theaterVideo = document.getElementById("theaterVideo");
        if (openTheater && theaterModal && theaterVideo) {
            openTheater.addEventListener("click", function () {
                video.pause();
                theaterVideo.currentTime = video.currentTime;
                theaterModal.classList.add("open");
                theaterVideo.play().catch(function () {});
            });
            theaterModal.querySelectorAll("[data-close-modal]").forEach(function (el) {
                el.addEventListener("click", function () {
                    theaterVideo.pause();
                    video.currentTime = theaterVideo.currentTime;
                    theaterModal.classList.remove("open");
                });
            });
        }
    }

    // 4. Interactive Photo Gallery Lightbox
    function initGalleryLightbox() {
        var items = Array.from(document.querySelectorAll(".gallery-item[data-full]"));
        var modal = document.getElementById("galleryLightbox");
        if (!items.length || !modal) return;

        var imgEl = document.getElementById("lightboxImg");
        var captionEl = document.getElementById("lightboxCaption");
        var currentIndex = 0;

        function showIndex(idx) {
            currentIndex = (idx + items.length) % items.length;
            var item = items[currentIndex];
            imgEl.src = item.getAttribute("data-full");
            captionEl.textContent = item.getAttribute("data-caption") || "";
            modal.classList.add("open");
        }

        items.forEach(function (item, idx) {
            item.addEventListener("click", function () {
                showIndex(idx);
            });
        });

        var prevBtn = document.getElementById("lightboxPrev");
        var nextBtn = document.getElementById("lightboxNext");
        if (prevBtn) prevBtn.addEventListener("click", function () { showIndex(currentIndex - 1); });
        if (nextBtn) nextBtn.addEventListener("click", function () { showIndex(currentIndex + 1); });

        document.addEventListener("keydown", function (e) {
            if (!modal.classList.contains("open")) return;
            if (e.key === "ArrowLeft") showIndex(currentIndex - 1);
            if (e.key === "ArrowRight") showIndex(currentIndex + 1);
            if (e.key === "Escape") modal.classList.remove("open");
        });
    }

    // 5. Generic Modal Close Handlers
    function initModals() {
        document.querySelectorAll(".modal-backdrop").forEach(function (backdrop) {
            backdrop.addEventListener("click", function (e) {
                if (e.target === backdrop) {
                    closeBackdrop(backdrop);
                }
            });
            backdrop.querySelectorAll("[data-close-modal]").forEach(function (btn) {
                btn.addEventListener("click", function () {
                    closeBackdrop(backdrop);
                });
            });
        });

        document.addEventListener("keydown", function (e) {
            if (e.key === "Escape") {
                document.querySelectorAll(".modal-backdrop.open").forEach(closeBackdrop);
            }
        });
    }

    function closeBackdrop(backdrop) {
        backdrop.classList.remove("open");
        backdrop.querySelectorAll("video").forEach(function (v) { v.pause(); });
    }

    // 6. Book Quick-View Modal + Interactive Sample Page Reader
    var currentDetailMeta = null;

    function initBookDetailAndReader() {
        var detailModal = document.getElementById("bookDetailModal");
        var readerModal = document.getElementById("bookReaderModal");
        var pages = [];
        var pageIndex = 0;
        var fontSize = 15.5;

        function extractMeta(el) {
            return {
                kode: el.getAttribute("data-kode") || "",
                judul: el.getAttribute("data-judul") || "",
                pengarang: el.getAttribute("data-pengarang") || "",
                penerbit: el.getAttribute("data-penerbit") || "",
                tahun: el.getAttribute("data-tahun") || "",
                kategori: el.getAttribute("data-kategori") || "",
                stok: parseInt(el.getAttribute("data-stok"), 10) || 0,
                gambar: el.getAttribute("data-gambar") || "assets/images/cover-teknologi.jpg"
            };
        }

        function openReader(meta) {
            if (!readerModal) return;
            if (detailModal) detailModal.classList.remove("open");
            pages = getPagesForBook(meta);
            pageIndex = 0;

            document.getElementById("readerCover").src = meta.gambar;
            document.getElementById("readerTitle").textContent = meta.judul;
            document.getElementById("readerSub").textContent = meta.pengarang + " • Kategori " + meta.kategori;

            var borrowBtn = document.getElementById("readerBorrowLink");
            if (borrowBtn) {
                if (meta.stok > 0) {
                    borrowBtn.href = "peminjaman?action=new&kode=" + encodeURIComponent(meta.kode);
                    borrowBtn.classList.remove("hidden");
                } else {
                    borrowBtn.classList.add("hidden");
                }
            }

            renderPage();
            readerModal.classList.add("open");
        }

        function renderPage() {
            var p = pages[pageIndex];
            if (!p) return;
            document.getElementById("readerPageTag").textContent = p.tag;
            document.getElementById("readerChapter").textContent = p.chapter;

            var bodyEl = document.getElementById("readerBody");
            bodyEl.innerHTML = "";

            (p.paragraphs || []).forEach(function (text) {
                var para = document.createElement("p");
                para.textContent = text;
                bodyEl.appendChild(para);
            });

            if (p.quote) {
                var q = document.createElement("blockquote");
                q.className = "reader-quote";
                q.textContent = "“" + p.quote + "”";
                bodyEl.appendChild(q);
            }

            if (p.code) {
                var pre = document.createElement("pre");
                pre.className = "reader-code";
                pre.textContent = p.code;
                bodyEl.appendChild(pre);
            }

            var paper = document.getElementById("readerPaper");
            if (paper) {
                paper.style.fontSize = fontSize + "px";
                paper.scrollTop = 0;
            }

            document.getElementById("readerPageIndicator").textContent =
                "Halaman " + (pageIndex + 1) + " / " + pages.length;

            var prevBtn = document.getElementById("readerPrev");
            var nextBtn = document.getElementById("readerNext");
            if (prevBtn) prevBtn.disabled = pageIndex === 0;
            if (nextBtn) nextBtn.disabled = pageIndex >= pages.length - 1;
        }

        document.addEventListener("click", function (e) {
            var readerBtn = e.target.closest("[data-book-reader]");
            if (readerBtn) {
                openReader(extractMeta(readerBtn));
                return;
            }

            var detailTrigger = e.target.closest("[data-book-detail]");
            if (detailTrigger && detailModal) {
                var meta = extractMeta(detailTrigger);
                currentDetailMeta = meta;
                document.getElementById("detailCover").src = meta.gambar;
                document.getElementById("detailKode").textContent = meta.kode || "-";
                document.getElementById("detailJudul").textContent = meta.judul || "-";
                document.getElementById("detailPengarang").textContent = meta.pengarang || "-";
                document.getElementById("detailPenerbit").textContent = meta.penerbit || "-";
                document.getElementById("detailTahun").textContent = meta.tahun || "-";
                document.getElementById("detailKategori").textContent = meta.kategori || "-";
                document.getElementById("detailStok").textContent =
                    meta.stok > 0 ? (meta.stok + " eksemplar tersedia") : "Stok sedang habis";

                var editLink = document.getElementById("detailEditLink");
                if (editLink) {
                    editLink.href = "buku?action=edit&kode=" + encodeURIComponent(meta.kode);
                }
                var borrowLink = document.getElementById("detailBorrowLink");
                if (borrowLink) {
                    if (meta.stok > 0) {
                        borrowLink.href = "peminjaman?action=new&kode=" + encodeURIComponent(meta.kode);
                        borrowLink.classList.remove("hidden");
                    } else {
                        borrowLink.classList.add("hidden");
                    }
                }
                detailModal.classList.add("open");
            }
        });

        var openFromDetail = document.getElementById("detailOpenReader");
        if (openFromDetail) {
            openFromDetail.addEventListener("click", function () {
                if (currentDetailMeta) openReader(currentDetailMeta);
            });
        }

        var prevBtn = document.getElementById("readerPrev");
        var nextBtn = document.getElementById("readerNext");
        if (prevBtn) {
            prevBtn.addEventListener("click", function () {
                if (pageIndex > 0) { pageIndex--; renderPage(); }
            });
        }
        if (nextBtn) {
            nextBtn.addEventListener("click", function () {
                if (pageIndex < pages.length - 1) { pageIndex++; renderPage(); }
            });
        }

        var fontDec = document.getElementById("readerFontDec");
        var fontInc = document.getElementById("readerFontInc");
        if (fontDec) {
            fontDec.addEventListener("click", function () {
                fontSize = Math.max(13, fontSize - 1.5);
                renderPage();
            });
        }
        if (fontInc) {
            fontInc.addEventListener("click", function () {
                fontSize = Math.min(20, fontSize + 1.5);
                renderPage();
            });
        }

        document.addEventListener("keydown", function (e) {
            if (!readerModal || !readerModal.classList.contains("open")) return;
            if (e.key === "ArrowLeft" && pageIndex > 0) { pageIndex--; renderPage(); }
            if (e.key === "ArrowRight" && pageIndex < pages.length - 1) { pageIndex++; renderPage(); }
        });
    }

    // 7. Digital Member Card Modal
    function initMemberCardModal() {
        var modal = document.getElementById("memberCardModal");
        if (!modal) return;

        document.addEventListener("click", function (e) {
            var trigger = e.target.closest("[data-member-detail]");
            if (!trigger) return;
            var nama = trigger.getAttribute("data-nama") || "-";
            document.getElementById("cardId").textContent = trigger.getAttribute("data-id") || "-";
            document.getElementById("cardNama").textContent = nama;
            document.getElementById("cardJk").textContent = trigger.getAttribute("data-jk") || "-";
            document.getElementById("cardTelp").textContent = trigger.getAttribute("data-telp") || "-";
            document.getElementById("cardAlamat").textContent = trigger.getAttribute("data-alamat") || "-";
            var status = trigger.getAttribute("data-status") || "Aktif";
            var statusBadge = document.getElementById("cardStatus");
            statusBadge.textContent = status;
            statusBadge.className = "badge " + (status === "Aktif" ? "badge-green" : "badge-gray");
            var editLink = document.getElementById("cardEditLink");
            if (editLink) {
                editLink.href = "anggota?action=edit&id=" + encodeURIComponent(trigger.getAttribute("data-id") || "");
            }
            modal.classList.add("open");
        });
    }

    // 8. Interactive Custom Delete Confirmation Modal
    function initDeleteModal() {
        var modal = document.getElementById("deleteConfirmModal");
        if (!modal) return;

        var labelEl = document.getElementById("deleteTargetLabel");
        var formEl = document.getElementById("deleteConfirmForm");
        var inputEl = document.getElementById("deleteTargetInput");

        document.addEventListener("click", function (e) {
            var btn = e.target.closest("[data-delete-trigger]");
            if (!btn) return;
            var id = btn.getAttribute("data-delete-id") || "";
            var label = btn.getAttribute("data-delete-label") || id;
            labelEl.textContent = label;
            inputEl.value = id;
            modal.classList.add("open");
        });

        if (formEl) {
            formEl.addEventListener("submit", function () {
                modal.classList.remove("open");
            });
        }
    }

    // 9. Catalog View Switcher (Grid/Table), Category/Status Chips, Live Filter & Sort
    function initCatalogControls() {
        var gridView = document.getElementById("gridView");
        var tableView = document.getElementById("tableView");
        var storageKey = gridView ? (gridView.getAttribute("data-view-key") || "perpus_view") : null;

        document.querySelectorAll(".view-btn[data-view]").forEach(function (btn) {
            btn.addEventListener("click", function () {
                setView(btn.getAttribute("data-view"));
            });
        });

        function setView(mode) {
            if (!gridView || !tableView) return;
            var isTable = mode === "table";
            gridView.classList.toggle("hidden", isTable);
            tableView.classList.toggle("hidden", !isTable);
            document.querySelectorAll(".view-btn[data-view]").forEach(function (b) {
                b.classList.toggle("active", b.getAttribute("data-view") === mode);
            });
            if (storageKey) localStorage.setItem(storageKey, mode);
        }

        if (storageKey) {
            var savedView = localStorage.getItem(storageKey);
            if (savedView === "table" || savedView === "grid") {
                setView(savedView);
            }
        }

        var activeFilter = "all";
        var liveSearch = document.getElementById("liveFilterInput");
        var sortSelect = document.getElementById("sortSelect");

        function applyFilters() {
            var q = liveSearch ? liveSearch.value.trim().toLowerCase() : "";
            var visibleCount = 0;

            document.querySelectorAll("[data-filter-item]").forEach(function (item) {
                var group = (item.getAttribute("data-filter-group") || "").toLowerCase();
                var text = (item.getAttribute("data-search-text") || "").toLowerCase();
                var matchGroup = activeFilter === "all" || group === activeFilter;
                var matchText = !q || text.indexOf(q) !== -1;
                var show = matchGroup && matchText;
                item.classList.toggle("hidden", !show);
                if (show && (!gridView || item.closest("#gridView"))) {
                    visibleCount++;
                }
            });

            var emptyHint = document.getElementById("clientEmptyHint");
            if (emptyHint && gridView) {
                var totalGridItems = gridView.querySelectorAll("[data-filter-item]").length;
                emptyHint.classList.toggle("hidden", totalGridItems === 0 || visibleCount > 0);
            }
        }

        document.querySelectorAll(".chip[data-filter]").forEach(function (chip) {
            chip.addEventListener("click", function () {
                activeFilter = (chip.getAttribute("data-filter") || "all").toLowerCase();
                document.querySelectorAll(".chip[data-filter]").forEach(function (c) {
                    c.classList.toggle("active", c === chip);
                });
                applyFilters();
            });
        });

        if (liveSearch) {
            liveSearch.addEventListener("input", applyFilters);
        }

        if (sortSelect && gridView) {
            sortSelect.addEventListener("change", function () {
                var val = sortSelect.value;
                var container = gridView.querySelector(".books-grid") || gridView;
                var cards = Array.from(container.querySelectorAll("[data-filter-item]"));
                cards.sort(function (a, b) {
                    if (val === "judul") {
                        return (a.getAttribute("data-sort-judul") || "").localeCompare(b.getAttribute("data-sort-judul") || "");
                    }
                    if (val === "tahun") {
                        return (parseInt(b.getAttribute("data-sort-tahun"), 10) || 0) - (parseInt(a.getAttribute("data-sort-tahun"), 10) || 0);
                    }
                    if (val === "stok") {
                        return (parseInt(b.getAttribute("data-sort-stok"), 10) || 0) - (parseInt(a.getAttribute("data-sort-stok"), 10) || 0);
                    }
                    return (a.getAttribute("data-sort-kode") || "").localeCompare(b.getAttribute("data-sort-kode") || "");
                });
                cards.forEach(function (c) { container.appendChild(c); });
            });
        }
    }

    // 10. Book Form Cover Picker, Auto-Match by Category & Live Preview Card
    function initBookFormPreview() {
        var previewImg = document.getElementById("previewCoverImg");
        if (!previewImg) return;

        var presetInput = document.getElementById("gambar_preset");
        var urlInput = document.getElementById("gambar_url");
        var fileInput = document.getElementById("gambar_file");
        var manualCoverPicked = false;

        var kodeEl = document.getElementById("kode_buku");
        var judulEl = document.getElementById("judul");
        var pengarangEl = document.getElementById("pengarang");
        var penerbitEl = document.getElementById("penerbit");
        var tahunEl = document.getElementById("tahun_terbit");
        var kategoriEl = document.getElementById("kategori");
        var stokEl = document.getElementById("stok");

        var categoryDefaultCovers = {
            "Teknologi": "assets/images/cover-teknologi.jpg",
            "Fiksi": "assets/images/cover-fiksi.jpg",
            "Bisnis": "assets/images/cover-bisnis.jpg",
            "Sejarah": "assets/images/cover-sejarah.jpg",
            "Sains": "assets/images/cover-sains.jpg",
            "Referensi": "assets/images/cover-referensi.jpg"
        };

        function selectCoverPreset(src) {
            if (presetInput) presetInput.value = src;
            previewImg.src = src;
            document.querySelectorAll(".cover-option").forEach(function (o) {
                o.classList.toggle("selected", o.getAttribute("data-cover") === src);
            });
        }

        function updateTextPreview() {
            var pKode = document.getElementById("previewKode");
            var pJudul = document.getElementById("previewJudul");
            var pJudulCover = document.getElementById("previewJudulCover");
            var pMeta = document.getElementById("previewMeta");
            var pKat = document.getElementById("previewKategori");
            var pStok = document.getElementById("previewStok");

            if (pKode && kodeEl) pKode.textContent = kodeEl.value.trim() || "BK000";
            var judulText = judulEl && judulEl.value.trim() ? judulEl.value.trim() : "Judul Buku Baru";
            if (pJudul) pJudul.textContent = judulText;
            if (pJudulCover) pJudulCover.textContent = judulText;
            if (pMeta) {
                var author = pengarangEl && pengarangEl.value.trim() ? pengarangEl.value.trim() : "Nama Pengarang";
                var pub = penerbitEl && penerbitEl.value.trim() ? penerbitEl.value.trim() : "Penerbit";
                var yr = tahunEl && tahunEl.value.trim() ? tahunEl.value.trim() : "2026";
                pMeta.textContent = author + " • " + pub + " (" + yr + ")";
            }
            if (pKat && kategoriEl) pKat.textContent = kategoriEl.value || "Kategori";
            if (pStok && stokEl) pStok.textContent = (stokEl.value || "0") + " eks";
        }

        if (kategoriEl) {
            kategoriEl.addEventListener("change", function () {
                updateTextPreview();
                if (!manualCoverPicked && (!urlInput || !urlInput.value.trim()) && categoryDefaultCovers[kategoriEl.value]) {
                    selectCoverPreset(categoryDefaultCovers[kategoriEl.value]);
                }
            });
        }

        [kodeEl, judulEl, pengarangEl, penerbitEl, tahunEl, stokEl].forEach(function (el) {
            if (el) {
                el.addEventListener("input", updateTextPreview);
                el.addEventListener("change", updateTextPreview);
            }
        });

        document.querySelectorAll(".cover-option[data-cover]").forEach(function (opt) {
            opt.addEventListener("click", function () {
                manualCoverPicked = true;
                if (urlInput) urlInput.value = "";
                selectCoverPreset(opt.getAttribute("data-cover"));
            });
        });

        if (urlInput) {
            urlInput.addEventListener("input", function () {
                var val = urlInput.value.trim();
                if (val.startsWith("http://") || val.startsWith("https://") || val.startsWith("assets/")) {
                    manualCoverPicked = true;
                    previewImg.src = val;
                }
            });
        }

        if (fileInput) {
            fileInput.addEventListener("change", function () {
                var file = fileInput.files && fileInput.files[0];
                if (!file) return;
                manualCoverPicked = true;
                var reader = new FileReader();
                reader.onload = function (ev) {
                    previewImg.src = ev.target.result;
                };
                reader.readAsDataURL(file);
            });
        }

        updateTextPreview();
    }

    // 11. Borrow Form Live Book Preview & Quick Duration Buttons
    function initBorrowForm() {
        var select = document.getElementById("borrowBookSelect");
        if (!select) return;

        function syncBookPreview() {
            var opt = select.options[select.selectedIndex];
            if (!opt || !opt.value) return;
            document.getElementById("borrowPreviewImg").src = opt.getAttribute("data-gambar") || "assets/images/cover-teknologi.jpg";
            document.getElementById("borrowPreviewKode").textContent = opt.value;
            document.getElementById("borrowPreviewStok").textContent = (opt.getAttribute("data-stok") || "0") + " eks";
            var judul = opt.getAttribute("data-judul") || "-";
            document.getElementById("borrowPreviewJudul").textContent = judul;
            document.getElementById("borrowPreviewJudulCover").textContent = judul;
            document.getElementById("borrowPreviewAuthor").textContent = opt.getAttribute("data-pengarang") || "-";
            document.getElementById("borrowPreviewKat").textContent = opt.getAttribute("data-kategori") || "-";
        }

        select.addEventListener("change", syncBookPreview);
        syncBookPreview();

        var tglPinjamEl = document.getElementById("tanggal_pinjam");
        var tglKembaliEl = document.getElementById("tanggal_kembali");
        document.querySelectorAll("[data-duration-days]").forEach(function (btn) {
            btn.addEventListener("click", function () {
                var days = parseInt(btn.getAttribute("data-duration-days"), 10) || 7;
                var base = (tglPinjamEl && tglPinjamEl.value) ? new Date(tglPinjamEl.value + "T00:00:00") : new Date();
                base.setDate(base.getDate() + days);
                var y = base.getFullYear();
                var m = String(base.getMonth() + 1).padStart(2, "0");
                var d = String(base.getDate()).padStart(2, "0");
                if (tglKembaliEl) tglKembaliEl.value = y + "-" + m + "-" + d;
                document.querySelectorAll("[data-duration-days]").forEach(function (b) {
                    b.classList.toggle("active", b === btn);
                });
            });
        });
    }

    // 12. Dismissible Alerts
    function initAlerts() {
        document.querySelectorAll(".alert-close").forEach(function (btn) {
            btn.addEventListener("click", function () {
                var box = btn.closest(".alert");
                if (box) box.remove();
            });
        });
    }

    document.addEventListener("DOMContentLoaded", function () {
        initTheme();
        initAnimations();
        initVideoPlayer();
        initGalleryLightbox();
        initModals();
        initBookDetailAndReader();
        initMemberCardModal();
        initDeleteModal();
        initCatalogControls();
        initBookFormPreview();
        initBorrowForm();
        initAlerts();
    });
})();
