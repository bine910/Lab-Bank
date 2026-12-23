# Câu hỏi cần LabBank xác nhận

Gom dần trong lúc phân tích. Mỗi câu ghi: vì sao cần hỏi, ảnh hưởng tới thiết kế nào.

| ID | Câu hỏi | Vì sao cần | Ảnh hưởng | Trạng thái |
|---|---|---|---|---|
| Q-01 | Hệ thống thẻ, LOS, Mobile Banking, CRM có lưu CIF của core không? Tỷ lệ bản ghi có CIF hợp lệ? | CIF chỉ là khoá của core; nối chéo hệ thống cần khoá có giá trị và trỏ đúng | Cách nhận diện khách hàng cho C360 | Mở |
| Q-02 | Một khách có thể có nhiều CIF không (mở ở nhiều chi nhánh)? Có quy trình gộp CIF không? | Vỡ điều kiện "một thực thể – một khoá" | Golden record, đếm trùng khách | Mở |
| Q-03 | Mobile Banking nhận diện người dùng bằng gì (SĐT, username, CIF)? Có bảng ánh xạ user ↔ CIF không? | SĐT có thể bị cấp lại, dùng chung | Nối dữ liệu hành vi số vào C360 | Mở |
| Q-04 | Với các nguồn LOS, Mobile Banking, CIC, Bảo hiểm, RWA, FTP, XHTD, Xử lý nợ, Kho giá, SMF: dữ liệu được lấy bằng cách nào (đẩy file, đọc thẳng DB hay CDC), bao lâu một lần, gửi toàn bộ hay chỉ phần thay đổi, nguồn có xoá cứng bản ghi không? | Tài liệu để "—" nên chưa biết cách nạp và tính chất dữ liệu của các nguồn này | Chọn cách nạp vào DWH (delete-reload hay UPSERT); cách xử lý bản ghi bị xoá; nguồn nào đáp ứng được yêu cầu độ trễ thấp | Mở |
| Q-05 | Với từng use case của C360 (marketing đẩy ưu đãi, phòng rủi ro xem tổng dư nợ, chăm sóc khách hàng), dữ liệu phải mới trong vòng bao lâu: vài giây, vài phút hay một ngày? | Y1 chỉ ghi chung "batch lẫn real-time", chưa có con số cho từng use case | Chọn batch hay streaming cho từng luồng; phạm vi MVP1 có cần real-time không | Mở |
| Q-06 | Số lượng khách hàng, số giao dịch mỗi ngày, số sự kiện app mỗi ngày và tốc độ tăng mỗi năm là bao nhiêu (con số ước lượng)? | Tài liệu chưa có số liệu khối lượng nào | Lựa chọn lưu trữ và tính toán phù hợp với khối lượng; có cần xử lý phân tán không | Mở |
| Q-07 | C360 có được dùng tên, địa chỉ, CCCD, SĐT của khách hàng thẻ ở dạng gốc không? Nếu không, có được dùng ở dạng đã mã hoá (băm, token) để so khớp không? | Tài liệu ghi tên và địa chỉ khách hàng thẻ bị set null do mask | Cách khớp khách hàng thẻ: chỉ theo CIF hay được khớp theo thuộc tính; mức che dữ liệu trong C360 | Mở |
| Q-08 | LabBank đã thu thập và lưu sự đồng ý của khách hàng cho việc dùng thông tin tín dụng (nhóm nợ, CIC) để chấm điểm, xếp hạng chưa? Trạng thái đồng ý nằm ở hệ thống nào? | Luật 91/2025/QH15, Điều 27, khoản 1, điểm b yêu cầu có sự đồng ý; tài liệu không nhắc tới | C360 có cần lưu trạng thái đồng ý không; dữ liệu nào được cấp cho NBO, CDP | Mở |