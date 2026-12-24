# Hướng dẫn cài đặt VNPT-CA Plugin & USB Token (VNPT-BHXH)

Tài liệu này dùng để cài lại từ đầu hoặc xử lý lỗi ký số trên trang **`https://kekhai.vnpt-bhxh.vn/tdtt`** khi chuyển sang máy tính Windows khác (USB Token **VNPT-CA Ace**).

---

## 1. Chuẩn bị bộ cài di động

Gom chung các file sau vào cùng 1 thư mục **`VNPT-CA_BoCaiPlugin\`** (có thể nén thành **`VNPT-CA_BoCaiPlugin.zip`** để lưu trên **Google Drive** hoặc chép vào **USB**):

- `VNPT-CA Plugin_Setup_1.0.2.7_PROD_signed.zip` *(hoặc bản mới tải từ nút **Trợ lý → Tải plugin ký số** trên trang VNPT-BHXH)*
- `HUONG_DAN_CAI_VNPT-CA.md` *(file này)*
- `cai_dat_nhanh.bat` *(script cài đặt từng bước có kiểm tra tự động)*
- **USB Token VNPT-CA Ace**

---

## 2. Cách dùng nhanh (Khuyên dùng)

1. Nếu tải `VNPT-CA_BoCaiPlugin.zip` từ Google Drive về, **giải nén toàn bộ thư mục `VNPT-CA_BoCaiPlugin`** ra ngoài trước (không bấm chạy trực tiếp bên trong file `.zip`).
2. Cắm **USB Token VNPT-CA Ace** vào máy tính.
3. Bấm đúp **`cai_dat_nhanh.bat`** → script tự xin quyền **Administrator** và hỏi xác nhận `Y/N` trước **5 bước**:
   - **Bước 1 — Kiểm tra & cài VNPT-CA Plugin:** Tự quét Registry xem máy đã có bản VNPT-CA Plugin nào chưa. Nếu chọn `Y`, tự chạy **`Unblock-File`**, giải nén vào `%TEMP%\VNPT_CA_Plugin_Setup` và mở trình cài đặt `.exe`.
   - **Bước 2 — Cài driver USB Token Ace:** Tự dò ổ đĩa ảo (`D:`..`Z:`) chứa **`setupTokenV8.exe`** và hỏi `Y/N` trước khi chạy.
   - **Bước 3 — Kiểm tra hậu cài đặt (`DAT / CHUA DAT`):** Kiểm tra dịch vụ/tiến trình VNPT-CA Plugin và chứng thư số VNPT-CA còn hạn trong `Cert:\CurrentUser\My`.
   - **Bước 4 — Dọn dẹp:** Hỏi xóa thư mục tạm `%TEMP%\VNPT_CA_Plugin_Setup` (giữ nguyên file `.zip` gốc), và hỏi có mở **Control Panel (`appwiz.cpl`)** để gỡ bản Plugin cũ bằng tay không.
   - **Bước 5 — Mở web:** Hỏi mở trang `https://kekhai.vnpt-bhxh.vn/tdtt`.
4. Trên trình duyệt (Chrome/Edge), nhấn **`Ctrl + F5`** rồi bấm **Lấy thông tin chữ ký số**.

---

## 3. Cách cài thủ công

1. Giải nén **`VNPT-CA Plugin_Setup_1.0.2.7_PROD_signed.zip`** → chuột phải file `.exe` → **Run as administrator** → **Next / Install → Finish**.
2. Cắm **USB Token** → mở ổ đĩa ảo **`CD Drive (E:) VNPT-CA Ace`** *(ký tự ổ đĩa có thể khác tùy máy)* → chuột phải **`setupTokenV8`** → **Run as administrator** → cài xong.
3. Quay lại `https://kekhai.vnpt-bhxh.vn/tdtt`, nhấn **`Ctrl + F5`** → bấm **Lấy thông tin chữ ký số** (chọn **Allow** nếu trình duyệt hỏi quyền truy cập mạng cục bộ).

---

## 4. Xử lý lỗi thường gặp

| Thông báo lỗi | Nguyên nhân | Cách xử lý |
| :--- | :--- | :--- |
| `Không tìm thấy Plugin ký số hoặc phiên bản hiện tại không lấy được chứng thư số.` | Chưa cài Plugin, dịch vụ chưa chạy, hoặc trình duyệt chặn. | Cài lại **Bước 1** (có thể gỡ bản cũ qua `appwiz.cpl`). Kiểm tra góc phải taskbar (`^`). Tắt tạm adblock. |
| `Không lấy được thông tin chứng thư số. Vui lòng kiểm tra thiết bị chữ ký số (USB token) và chọn lại chứng thư.` | Plugin chạy rồi nhưng chưa đọc được chứng thư số từ USB Token. | Chạy **Bước 2** (`setupTokenV8.exe`). Đổi cổng USB hoặc kiểm tra `Windows + R` → `certmgr.msc` → `Personal → Certificates`. |

---

## 5. Dọn file sau khi cài xong

- **Có thể xóa an toàn:** Thư mục giải nén tạm (`VNPT-CA Plugin_Setup_1.0.2.7_PROD_signed\` hoặc `%TEMP%\VNPT_CA_Plugin_Setup`).
- **Tuyệt đối KHÔNG xóa:** Thư mục cài đặt chương trình **`VNPT-CA Plugin`** (chứa `.dll`, `.exe`, `unins000.exe` đang chạy).
