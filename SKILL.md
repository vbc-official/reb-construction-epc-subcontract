---
name: reb-construction-epc-subcontract
description: >-
  Kích hoạt khi: Khi chủ đầu tư ký hợp đồng với Tổng thầu thi công (D&B hoặc EPC) cho dự án nhà xưởng, tòa nhà, hạ tầng. Soạn thảo và rà soát Hợp đồng tổng thầu Thiết kế - Cung cấp thiết bị - Thi công (EPC) và Hợp đồng thầu phụ thi công xây dựng theo Nghị định 37/2015/NĐ-CP và thông lệ FIDIC nhằm kiểm soát tiến độ, chất lượng và rủi ro thanh toán. Đầu ra: Dự thảo Hợp đồng EPC / Hợp đồng thi công / Hợp đồng thầu phụ hoàn chỉnh.
---

# Soạn thảo Hợp đồng tổng thầu EPC và hợp đồng thầu phụ thi công

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Repository:** `vbc-official/reb-construction-epc-subcontract`

## 1. Khi nào kích hoạt
- Khi chủ đầu tư ký hợp đồng với Tổng thầu thi công (D&B hoặc EPC) cho dự án nhà xưởng, tòa nhà, hạ tầng.
- Khi Tổng thầu ký hợp đồng giao khoán lại từng phần việc chuyên môn (cọc, kết cấu, MEP, nhôm kính) cho các thầu phụ.
- Khi cần chuẩn hóa cơ chế thanh toán lưng chừng (Back-to-Back), bảo lãnh, phạt chậm tiến độ và chấm dứt hợp đồng.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Xây dựng số 50/2014/QH13 (sửa đổi 2020) - Chương VII về Hợp đồng trong hoạt động xây dựng.
- Nghị định 37/2015/NĐ-CP và Nghị định 50/2021/NĐ-CP về Hợp đồng xây dựng; Thông tư 02/2023/TT-BXD hướng dẫn mẫu hợp đồng.
- Thông lệ quốc tế FIDIC (Red Book cho thi công, Yellow Book cho D&B, Silver Book cho EPC Turnkey).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Loại hợp đồng và hình thức giá** | EPC/Turnkey, Thi công (Build) hay Thầu phụ; giá trọn gói (Lump Sum), theo đơn giá cố định hay đơn giá điều chỉnh. |
| **Phạm vi công việc và ranh giới giao diện** | Bảng phân chia trách nhiệm (Responsibility Matrix) giữa Chủ đầu tư - Tổng thầu - Thầu phụ, đặc biệt là phần vật tư cấp A (nếu có). |
| **Tiến độ tổng thể và các mốc phạt** | Ngày khởi công, các mốc tiến độ trung gian (Milestones), ngày hoàn thành bàn giao và mức phạt chậm tiến độ. |
| **Điều kiện tạm ứng, thanh toán và bảo lãnh** | Tỷ lệ tạm ứng, điều kiện giải ngân theo mốc/hàng tháng, tỷ lệ giữ lại bảo hành (Retention) và các loại bảo lãnh ngân hàng. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Xác định hình thức hợp đồng và thứ tự ưu tiên tài liệu
  - Lựa chọn loại giá hợp đồng phù hợp (Trọn gói khi thiết kế đã rõ 100%; Đơn giá cố định khi khối lượng có thể biến động).
  - Quy định rõ thứ tự ưu tiên áp dụng khi có mâu thuẫn giữa các tài liệu: Hợp đồng -> Điều kiện cụ thể -> Điều kiện chung -> Chỉ dẫn kỹ thuật -> Bản vẽ -> BOQ.

### Bước 2: Thiết lập phạm vi công việc và ma trận ranh giới (Interface Matrix)
  - Liệt kê chi tiết các hạng mục bao gồm và không bao gồm (Exclusions) trong giá hợp đồng.
  - Với hợp đồng EPC: quy định rõ trách nhiệm của Tổng thầu đối với sai sót thiết kế, cấp phép kết nối hạ tầng và chạy thử nghiệm thu hiệu năng (Performance Test).

### Bước 3: Soạn điều khoản tạm ứng, thanh toán và bảo lãnh ngân hàng
  - Quy định điều kiện tiên quyết để nhận tạm ứng (phải nộp Bảo lãnh tạm ứng và Bảo lãnh thực hiện hợp đồng vô điều kiện, không hủy ngang).
  - Đối với hợp đồng thầu phụ: cân nhắc điều khoản thanh toán theo giai đoạn nghiệm thu và kiểm soát rủi ro điều khoản Pay-when-paid theo quy định pháp luật.

### Bước 4: Quy định chặt chẽ về phát sinh (VO), phạt vi phạm và bất khả kháng
  - Yêu cầu mọi phát sinh thay đổi thiết kế hoặc khối lượng phải có Chỉ thị thay đổi (Variation Instruction) bằng văn bản trước khi thi công.
  - Đặt mức phạt chậm tiến độ (Liquidated Damages) theo %/ngày hoặc %/tuần và mức trần phạt tối đa (thường 8%-12% giá trị hợp đồng tùy nguồn vốn).

### Bước 5: Thiết kế điều khoản bàn giao, bảo hành và chấm dứt hợp đồng
  - Quy định điều kiện cấp Biên bản nghiệm thu bàn giao (TOC) và Biên bản hết thời hạn bảo hành (DLP).
  - Làm rõ quyền tạm ngừng hoặc chấm dứt hợp đồng khi một bên vi phạm nghiêm trọng, kèm cơ chế thu giữ vật tư/thiết bị và thanh quyết toán phần việc đã làm.

## 5. Công thức & Quy tắc kiểm soát
- Giới hạn phạt vi phạm hợp đồng xây dựng sử dụng vốn nhà nước: Không quá 12% giá trị phần hợp đồng bị vi phạm (theo Luật Xây dựng).
- Mức bảo đảm thực hiện hợp đồng thông thường: 2% - 10% giá trị hợp đồng (với dự án vốn nhà nước theo Nghị định 37/2015/NĐ-CP và Luật Đấu thầu).
- Mức tiền giữ lại bảo hành (Retention Money) phổ biến: 5% giá trị quyết toán (hoặc thay thế bằng Bảo lãnh bảo hành ngân hàng có giá trị tương đương).

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Không quy định thứ tự ưu tiên tài liệu hợp đồng, dẫn đến tranh cãi khi bản vẽ chi tiết khác với bảng tiên lượng BOQ.
- [!] Thiếu điều khoản thu hồi tiền tạm ứng dần qua từng đợt thanh toán (Advance Payment Recovery), khiến tổng thầu/thầu phụ nhận nhiều tiền hơn khối lượng thực tế.
- [!] Ký hợp đồng EPC trọn gói nhưng chủ đầu tư vẫn can thiệp sâu vào chỉ định nhà cung cấp, làm mờ ranh giới trách nhiệm bảo hành và tiến độ.

### Checklist đầu ra bắt buộc
- [ ] Dự thảo Hợp đồng EPC / Hợp đồng thi công / Hợp đồng thầu phụ hoàn chỉnh.
- [ ] Ma trận phân chia trách nhiệm (Responsibility & Interface Matrix) và thứ tự ưu tiên tài liệu.
- [ ] Bộ mẫu phụ lục Bảo lãnh tạm ứng, Bảo lãnh thực hiện hợp đồng và Bảo lãnh bảo hành.
- [ ] Checklist rà soát các điều khoản rủi ro về thanh toán, phạt tiến độ và phát sinh.
