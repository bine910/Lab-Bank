# LabBank — Data Platform case

Dự án làm theo một case LabBank: một ngân hàng thương mại đang có kho dữ liệu BI-MIS chạy batch theo ngày, muốn chuyển sang nền tảng dữ liệu mới, sản phẩm đầu tiên là **Customer 360**.

> **Bài toán trong một câu:** kho hiện tại trả lời *"cuối ngày hôm qua, các con số của ngân hàng là bao nhiêu, cắt theo chi nhánh và sản phẩm"*; yêu cầu mới cần trả lời *"khách hàng này là ai, đang dùng gì, đang làm gì với ngân hàng, và ngay lúc này nên làm gì với họ"*.

## Bài toán

### Hiện trạng (AS-IS)

```mermaid
flowchart LR
    A["Nguồn<br/>T24, Thẻ, Upload Excel,<br/>CRM, LOS, Mobile Banking..."] -->|"File CSV mỗi ngày /<br/>đọc thẳng DB"| B["SRC_"]
    B --> C["STAGE_"]
    C --> D["STG_<br/>khuôn OFSAA"]
    D --> E["DIM_ / FCT_"]
    E --> F["Báo cáo MIS"]
```

| Đặc điểm | Chi tiết |
|---|---|
| Nguồn | ~16 nhóm nguồn, core banking **T24** là chính |
| Cách nạp | T24, thẻ: file CSV mỗi ngày sau EOD — CRM: đọc thẳng DB — nhiều nguồn chưa rõ |
| Mô hình | 4 tầng `SRC → STAGE → STG → DIM/FCT` chung một database (~700 bảng), theo khuôn Oracle OFSAA, nạp bằng ODI |
| Fact | Periodic snapshot, ví dụ `FCT_DEPOSITS`: 1 tài khoản × 1 ngày nghiệp vụ (`FIC_MIS_DATE`) |
| Chạy lại | Delete-reload theo ngày → idempotent |
| Khách hàng | `DIM_CUSTOMER` chỉ lấy từ T24; thẻ, LOS, Mobile Banking mang CIF nhưng mỗi nguồn một bảng khách hàng riêng; bảo hiểm, CIC không có CIF |

### Yêu cầu mới

| # | Yêu cầu | Loại |
|---|---|---|
| Y1 | Xử lý cả batch lẫn real-time | Chức năng / phi chức năng |
| Y2 | Sau này chuyển lên cloud phải dễ | Phi chức năng |
| Y3 | Phân tích được dữ liệu trong thời gian ngắn | Phi chức năng |
| Y4 | Phải tính đến kho dữ liệu đang có | Ràng buộc |
| Y5 | Sản phẩm đầu tiên là Customer 360: MVP1 tháng 9–12, MVP tiếp theo tháng 1–4 | Chức năng + ràng buộc |
| Y6 | Cấp dữ liệu cho CDP và gợi ý sản phẩm (NBO); dùng dữ liệu web/app, đối tác, bên thứ ba | Chức năng |
| Y7 | Định danh mỗi khách hàng là duy nhất | Chức năng |
| Y8 | Dữ liệu có owner, steward và yêu cầu chất lượng rõ ràng | Phi chức năng |

### Khoảng cách

| # | Yêu cầu | Khoảng cách | Nhóm |
|---|---|---|---|
| K1 | Y5, Y7 | Khách hàng chưa được hợp nhất giữa các nguồn | Dữ liệu |
| K2 | Y1 | Chưa có luồng real-time | Kỹ thuật |
| K3 | Y6 | Thiếu dữ liệu số: clickstream web/app, đối tác, bên thứ ba | Kỹ thuật + tổ chức |
| K4 | Y6 | Chưa có đầu ra cho CDP, NBO, mô hình ML | Kỹ thuật |
| K5 | Y8 | Chưa có owner theo vùng dữ liệu; một phần dữ liệu nhập tay qua Excel | Tổ chức |
| K6 | Y8 | Metadata nằm trong file Word/Excel, khó tin cậy | Quy trình |
| K7 | Y3 | Mô hình phức tạp, nhiều tầng chép qua lại | Kỹ thuật |
| K8 | Y2 | Chưa rõ mức phụ thuộc vào database, OFSAA, ODI | Kỹ thuật |

Khó nhất: **K1** và **K3**. K1, K5, K6 không tự hết khi đổi kiến trúc.

### Phát biểu bài toán

> Xây một nền tảng dữ liệu chạy song song với kho BI-MIS hiện có, nhận cả batch lẫn real-time, dễ chuyển lên cloud, có người chịu trách nhiệm cho từng vùng dữ liệu, và trước hết làm ra **Customer 360** cấp dữ liệu cho MarTech — bắt đầu từ bài toán định danh khách hàng trên T24, thẻ, LOS, Mobile Banking và CRM.

### Câu hỏi còn mở

Chi tiết ở [`docs/01_problem/open_questions.md`](docs/01_problem/open_questions.md), gồm 4 nhóm:

- **Khách hàng:** mỗi hệ thống nhận diện khách hàng bằng gì, CIF có đúng và đủ không.
- **Nguồn dữ liệu:** cách lấy, tần suất, full hay delta, có xoá cứng không.
- **NFR:** độ trễ cho từng use case, khối lượng dữ liệu.
- **Bảo mật:** dữ liệu cá nhân nào được dùng, ở dạng nào, đã có sự đồng ý chưa (Luật 91/2025/QH15, Điều 27).

## Giai đoạn

| # | Giai đoạn | Đầu ra | Trạng thái |
|---|---|---|---|
| 1 | Hiểu bài toán | AS-IS, yêu cầu mới, khoảng cách, câu hỏi mở (`docs/01_problem/`) | Xong |
| 2 | Solution | Kiến trúc + ADR (`docs/adr/`) | Chưa |
| 3 | Build | Code pipeline, mô hình dữ liệu | Chưa |

## Cấu trúc

```
.
├── reference/        # tài liệu gốc của case — KHÔNG commit (gitignored)
├── docs/
│   ├── 01_problem/   # phân tích bài toán
│   └── adr/          # quyết định kiến trúc
└── asis_dwh/         # mô phỏng tối thiểu DWH hiện trạng để hiểu input
    └── sql/          # 00_seed, 10_load (delete-reload), 11_upsert
```

## Quy tắc

- Tài liệu gốc chỉ nằm trong `reference/`, không commit, không publish.
- Repo để **private**.
- Tech stack của giai đoạn 2–3 chưa chốt; mỗi lựa chọn ghi thành một ADR.
- Commit theo Conventional Commits, ví dụ `feat(asis): delete-reload fct_deposits`.