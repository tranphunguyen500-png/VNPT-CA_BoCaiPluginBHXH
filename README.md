# VNPT-CA_BoCaiPluginBHXH

Bộ script và tài liệu hướng dẫn cài đặt nhanh **VNPT-CA Plugin** và driver **USB Token VNPT-CA Ace** cho trang kê khai bảo hiểm xã hội điện tử **VNPT-BHXH** (`https://kekhai.vnpt-bhxh.vn/tdtt`).

> **Lưu ý:** Repo này **không** chứa file bộ cài gốc `VNPT-CA Plugin_Setup_*.zip` hoặc thông tin cá nhân/chứng thư số. Bạn tự tải bộ cài chính chủ từ nút **Trợ lý → Tải plugin ký số** trên trang VNPT-BHXH và đặt ngang hàng với các file trong thư mục này.

---

## Cấu trúc repo

| File | Công dụng |
| :--- | :--- |
| `cai_dat_nhanh.bat` | Script Windows cài đặt tương tác 5 bước (`Y/N`), tự xin quyền Admin, tự gỡ chặn `Unblock-File`, kiểm tra bản cũ qua Registry, tự dò `setupTokenV8.exe`, kiểm tra hậu cài đặt (`DAT / CHUA DAT`), mở nhanh `appwiz.cpl` & trang VNPT-BHXH. |
| `HUONG_DAN_CAI_VNPT-CA.md` | Hướng dẫn chi tiết quy trình cài nhanh, cài thủ công, bảng xử lý 2 lỗi thường gặp và lưu ý dọn file. |
| `dong_goi_bo_cai.ps1` | Script PowerShell tự gom 3 file (`cai_dat_nhanh.bat`, `HUONG_DAN_CAI_VNPT-CA.md`, và `VNPT-CA Plugin_Setup_*.zip`) vào `D:\VNPT-CA_BoCaiPlugin\` và nén thành `D:\VNPT-CA_BoCaiPlugin.zip`. |
| `.gitignore` | Bỏ qua file bộ cài nặng (`*.zip`, `*.exe`, `*.msi`), thư mục tạm và file hệ thống Windows. |
| `LICENSE` | Giấy phép MIT. |

---

## Cách sử dụng nhanh

1. Tải repo này về (hoặc `git clone`):
   ```bash
   git clone https://github.com/tranphunguyen500-png/VNPT-CA_BoCaiPluginBHXH.git
   ```
2. Tải file bộ cài **`VNPT-CA Plugin_Setup_1.0.2.7_PROD_signed.zip`** (hoặc phiên bản mới nhất từ trang **VNPT-BHXH → Trợ lý → Tải plugin ký số**) và đặt chung thư mục với `cai_dat_nhanh.bat`.
3. Cắm **USB Token VNPT-CA Ace** vào máy tính Windows.
4. Bấm đúp **`cai_dat_nhanh.bat`** và làm theo 5 bước xác nhận (`Y/N`) trên màn hình.
5. Nếu muốn đóng gói gọn thành `D:\VNPT-CA_BoCaiPlugin\` và `D:\VNPT-CA_BoCaiPlugin.zip` (để lưu USB/Google Drive), chạy:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\dong_goi_bo_cai.ps1
   ```

Chi tiết đầy đủ và cách xử lý lỗi xem tại [HUONG_DAN_CAI_VNPT-CA.md](./HUONG_DAN_CAI_VNPT-CA.md).

---

## Giấy phép

Phát hành theo giấy phép [MIT](./LICENSE).
