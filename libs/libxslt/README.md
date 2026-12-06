# libxslt self-hosted (WebAssembly)

Bộ máy XSLT 1.0 cho `office/tax-return-viewer` (`scripts/office/tax-return-viewer/engine.ts`).
Chrome đã gỡ `XSLTProcessor` (từ bản 158), nên site mang theo bộ máy riêng.

| File | Nguồn | Version |
| ---- | ----- | ------- |
| `libxslt.mjs` | glue Emscripten, build từ `read-itax-viewer/poc/engines/libxslt-wasm/` | libxslt **1.1.42** + libxml2 **2.13.5** (+ libexslt) |
| `libxslt.wasm` | như trên | như trên |

Ghi chú:

- Giấy phép: libxml2, libxslt đều MIT.
- Build: `build.sh` chạy trong Docker `emscripten/emsdk`, tarball được kiểm sha256.
  `glue.c` thêm cầu nối extension function sang JS (`Module.xsltBridge`) và các
  hàm export `_ix_init`, `_ix_register`, `_ix_transform`, `_ix_errors`.
- **Version coupling**: `libxslt.mjs` và `libxslt.wasm` phải cùng một lần build.
  Hợp đồng giữa glue và JS nằm ở `LibxsltModule` trong
  `scripts/office/tax-return-viewer/libxslt-bridge.ts`; đổi `glue.c` thì sửa cả hai.
- Không import trực tiếp từ code nguồn: Vite dev chặn import file trong `public/`.
  `engine.ts` tải glue qua Blob URL và truyền `locateFile` để tìm `.wasm`.
- Cập nhật: chạy `npx tsx scripts/sync-tax-return-viewer.ts <read-itax-viewer>/poc/web/site`
  trong `web/` (chép cả engine lẫn dữ liệu `public/data/tax-return-viewer/`).
