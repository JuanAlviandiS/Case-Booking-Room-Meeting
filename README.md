# Booking Room Meeting — Microsoft Dynamics 365 Business Central (AL Extension)

Extension AL untuk **Microsoft Dynamics 365 Business Central** yang mengelola master data ruang meeting, transaksi pemesanan ruangan, validasi jadwal dan kapasitas otomatis, serta alur persetujuan status berbasis role (**Object ID Range: `50100..50149`**).

## Fitur Utama

- **Manajemen Master Ruangan (`Table 50100`, `Page 50100`):** Mencatat kode ruang, nama, lokasi, kapasitas, fasilitas, status aktif, serta `FlowField` dinamis **Total Confirmed Bookings**.
- **Pencatatan Transaksi Booking (`Table 50101`, `Page 50101–50102`):**
  - `OnInsert`: Otomatis mengisi `Status = Draft` dan `Requested By = UserId()`.
  - `OnValidate` (`Room Code`): Memastikan ruangan berstatus `Active = true` dan menyalin `Room Name` secara otomatis.
  - `OnDelete`: Mencegah penghapusan langsung pada booking berstatus `Confirmed` atau `Completed`.
- **Validasi Aturan Bisnis Otomatis (`Codeunit 50100`):**
  - Memastikan ruangan aktif sebelum konfirmasi.
  - Validasi waktu (`Booking Date >= Today()` dan `End Time > Start Time`).
  - Validasi kapasitas (`Participant Count > 0` dan `<= Capacity`).
  - **Anti Double-Booking:** Mencegah bentrok jadwal pada ruangan dan tanggal yang sama untuk booking berstatus `Confirmed`.
- **Alur Status Transaksi (`Enum 50100`):**
  - `Draft` → `Confirmed` → `Completed`
  - `Draft` / `Confirmed` → `Cancelled` *(slot ruangan otomatis terbuka kembali)*
- **Pemisahan Hak Akses Role (`PermissionSet 50100–50101`):**
  - **Admin / GA (`Meeting Room Admin`):** Mengelola master ruangan, membatalkan booking siapa saja, dan menandai booking sebagai `Completed`.
  - **Employee / User (`Meeting Room User`):** Melihat daftar ruangan (*read-only*), membuat serta mengkonfirmasi booking milik sendiri, dan hanya dapat membatalkan booking milik sendiri (`Requested By = UserId()`).

## Daftar Objek AL

| Tipe | ID | Nama Objek | File |
| :--- | :--- | :--- | :--- |
| Enum | `50100` | `"Booking Status"` | [Enum50100.BookingStatus.al](src/enum/Enum50100.BookingStatus.al) |
| Table | `50100` | `"Meeting Room"` | [Tab50100.MeetingRoom.al](src/table/Tab50100.MeetingRoom.al) |
| Table | `50101` | `"Meeting Room Booking"` | [Tab50101.MeetingRoomBooking.al](src/table/Tab50101.MeetingRoomBooking.al) |
| Codeunit | `50100` | `"Meeting Room Booking Mgt."` | [Cod50100.MeetingRoomBookingMgt.al](src/codeunit/Cod50100.MeetingRoomBookingMgt.al) |
| Page | `50100` | `"Meeting Room List"` | [Pag50100.MeetingRoomList.al](src/page/Pag50100.MeetingRoomList.al) |
| Page | `50101` | `"Meeting Room Booking List"` | [Pag50101.MeetingRoomBookingList.al](src/page/Pag50101.MeetingRoomBookingList.al) |
| Page | `50102` | `"Meeting Room Booking Card"` | [Pag50102.MeetingRoomBookingCard.al](src/page/Pag50102.MeetingRoomBookingCard.al) |
| PermissionSet | `50100` | `"Meeting Room Admin"` | [PermSet50100.MeetingRoomAdmin.al](src/permissionset/PermSet50100.MeetingRoomAdmin.al) |
| PermissionSet | `50101` | `"Meeting Room User"` | [PermSet50101.MeetingRoomEmployee.al](src/permissionset/PermSet50101.MeetingRoomEmployee.al) |

## Cara Menjalankan di Sandbox Business Central

1. Buka folder repository ini di **Visual Studio Code** dengan extension **AL Language** (`ms-dynamics-smb.al`) terpasang.
2. Buat file `.vscode/launch.json` untuk mengarah ke Cloud Sandbox Anda (misalnya tekan `F5` / `Run -> Add Configuration` lalu pilih konfigurasi **Microsoft cloud sandbox**).
3. Jalankan **`AL: Download Symbols`** melalui Command Palette (`Ctrl+Shift+P`).
4. Tekan **`Ctrl+Shift+B`** untuk kompilasi paket `.app`, lalu **`Ctrl+F5`** untuk publish ke Sandbox.
5. Di Business Central, gunakan fitur pencarian (**Tell Me / `Alt+Q`**) untuk membuka **`Meeting Room List`** dan **`Meeting Room Booking List`**.
