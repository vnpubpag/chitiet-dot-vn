# PP-OCRv6 small (ONNX)

Model cho chế độ "OCR chính xác cao" của `office/pdf-to-docx` và
`office/pdf-to-xlsx` (`scripts/office/pdf-to-docx/scan/ppocr.ts`), chạy bằng
ONNX Runtime ở `/libs/onnxruntime/`.

| File | Nguồn (Hugging Face) |
| ---- | -------------------- |
| `det.onnx` | `PaddlePaddle/PP-OCRv6_small_det_onnx`, file `inference.onnx` |
| `rec.onnx` | `PaddlePaddle/PP-OCRv6_small_rec_onnx`, file `inference.onnx` |
| `dict.json` | mảng `PostProcess.character_dict` trong `inference.yml` của bản rec |

- Giấy phép: Apache License 2.0, bản quyền PaddlePaddle Authors. Model giữ
  nguyên, chỉ đổi tên file.
- `rec.onnx` và `dict.json` phải lấy cùng một bản: lệch từ điển là chữ đọc ra
  sai hết.
- Từ điển thiếu 44/67 nguyên âm có dấu của tiếng Việt, nên model chỉ dùng để dò
  dòng và đọc số; chữ tiếng Việt vẫn do Tesseract đọc.
