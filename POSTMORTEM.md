Upaya peluncuran aplikasi secara manual gagal dilakukan pada iterasi-iterasi awal karena ketiadaan berkas dependensi di dalam artefak rilis dan adanya kesalahan pengetikan instruksi operasional.

## Kronologi (timeline)
1. Ops menerima artefak dari Dev yang ternyata tidak menyertakan file `requirements.txt`.
2. Ops mencoba menjalankan instalasi dan gagal. Ops meminta klarifikasi.
3. Dev menyuruh menginstal dependensi, namun terjadi kesalahan ketik (`requerements.txt`), sehingga instalasi kembali gagal.
4. Muncul masalah *externally-managed-environment* karena ketiadaan instruksi pembuatan *virtual environment*.
5. Setelah 6 kali percobaan dan klarifikasi, lingkungan berhasil disamakan dan aplikasi berjalan.

## Dampak (waktu terbuang, jumlah kegagalan)
- **Kegagalan:** Terjadi 6 kali kegagalan eksekusi (Change Failure Rate tinggi).
- **Pemborosan Waktu:** Total Lead Time mencapai 70 menit, dengan Wait Time (waktu terbuang) sebanyak 64 menit. Flow Efficiency hanya mencapai 8,57%.

## Akar Masalah pada SISTEM (bukan pada orang)
Desain alur kerja sangat rentan karena masih mengandalkan intervensi manual (dokumen teks `HANDOVER.MD`) untuk menyinkronkan dua lingkungan (mesin Dev dan Ops) yang berbeda, tanpa adanya mekanisme otomasi lingkungan (*environment as code*).

## Tindakan Perbaikan (action items) + penanggung jawab peran
- Mengganti instruksi teks manual menjadi skrip otomasi `setup.sh` yang mengeksekusi penyiapan *virtual environment* dan instalasi secara deterministik. (Penanggung Jawab: Tim Engineering terpadu).
- Mengamankan repositori dari file sampah dan rahasia menggunakan `.gitignore`.

## Pelajaran yang Diambil
Otomasi (The First Way: Flow) jauh lebih andal daripada mengandalkan ketelitian manusia dalam membaca dokumen panjang. Standarisasi lingkungan sangat penting untuk menghindari kendala "it works on my machine".
