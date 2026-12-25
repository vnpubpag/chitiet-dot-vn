# pdfjs: bộ giải nén ảnh (WASM)

Copy từ `node_modules/pdfjs-dist/wasm/`, version **5.7.284**. pdfjs 5 không còn
giải nén sẵn một số kiểu ảnh, thiếu các file này thì ảnh **biến mất mà không báo
lỗi**, trang scan render ra gần như trắng:

| File | Dùng cho |
| ---- | -------- |
| `jbig2.wasm` | ảnh đen trắng CCITT (G3/G4) và JBIG2, rất hay gặp ở máy scan |
| `openjpeg.wasm` | ảnh JPEG 2000 |
| `qcms_bg.wasm` | chuyển màu theo hồ sơ ICC |

Khi nâng cấp `pdfjs-dist` phải copy lại cả ba file cùng version. Đường dẫn khai ở
`src/scripts/office/pdf-to-docx/pdf-loader.ts` (`wasmUrl`).
