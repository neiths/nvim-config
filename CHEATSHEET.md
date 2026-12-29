# Neovim (LazyVim) Cheatsheet

Mặc định `<leader>` là phím **`Space`**. Tài liệu này khớp với cấu hình LazyVim + Snacks + Grug-Far + DAP Python hiện tại của bạn.

---

## 1. Chia màn hình (Split) & Di chuyển cửa sổ

| Phím tắt | Tác dụng |
|---|---|
| `<leader>\|` hoặc `<C-w>v` | Chia đôi màn hình theo chiều **dọc** (Vertical split) |
| `<leader>-` hoặc `<C-w>s` | Chia đôi màn hình theo chiều **ngang** (Horizontal split) |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Di chuyển sang cửa sổ Trái / Dưới / Trên / Phải |
| `<leader>wd` hoặc `<C-w>c` | Đóng cửa sổ hiện tại |
| `<C-w>o` | Đóng **tất cả** cửa sổ khác (chỉ giữ cửa sổ hiện tại) |
| `<leader>wm` | Phóng to toàn màn hình cửa sổ hiện tại (Zoom toggle) |
| `<C-w>x` | Đổi chỗ 2 cửa sổ cạnh nhau |
| `<C-w>H` / `J` / `K` / `L` | Đẩy hẳn cửa sổ hiện tại sang Trái / Dưới / Trên / Phải |

*(Mẹo: Khi mở file từ Explorer hoặc Picker, có thể bấm `<C-v>` để mở ở split dọc, `<C-s>` để mở ở split ngang.)*

---

## 2. Tăng / Giảm kích thước màn hình (Resize)

| Phím tắt / Lệnh | Tác dụng |
|---|---|
| `<C-Up>` / `<C-Down>` | Tăng / giảm **chiều cao** (+2 / -2 dòng) |
| `<C-Right>` / `<C-Left>` | Tăng / giảm **chiều rộng** (+2 / -2 cột) |
| `<C-w>=` | Chia đều kích thước tất cả các cửa sổ |
| `<C-w>_` / `<C-w>\|` | Phóng tối đa chiều cao / chiều rộng |
| `<C-w><space>` | Bật **Window Hydra Mode** (nhấn liên tục `+`/`-`/`<`/`>` để chỉnh size mà không cần giữ `Ctrl`) |
| `:vertical resize 80` | Đặt chiều rộng chính xác 80 cột |
| `:resize +10` | Tăng chiều cao thêm 10 dòng |

---

## 3. Tìm kiếm trong file hiện tại (Local Search)

| Phím tắt | Tác dụng |
|---|---|
| `/từ_khóa` + `Enter` | Tìm xuôi xuống trong file |
| `?từ_khóa` + `Enter` | Tìm ngược lên trong file |
| `n` / `N` | Nhảy tới kết quả **tiếp theo** / **trước đó** |
| `*` / `#` | Tìm nhanh chính **từ đang đặt con trỏ** (xuôi / ngược) |
| `<Esc>` | Xóa highlight sau khi tìm |
| `<leader>sb` | Tìm mờ (fuzzy) các dòng trong file hiện tại (Snacks) |
| `s` + 2 ký tự | **Flash Jump** — nhảy thẳng tới bất kỳ chỗ nào đang hiện trên màn hình |

---

## 4. Tìm kiếm toàn dự án (Global Search)

| Phím tắt | Tác dụng |
|---|---|
| `<leader><space>` hoặc `<leader>ff` | Tìm **file theo tên** (Root dự án) |
| `<leader>fF` | Tìm file theo tên (thư mục hiện tại `cwd`) |
| `<leader>/` hoặc `<leader>sg` | Tìm **nội dung (grep)** toàn dự án |
| `<leader>sG` | Grep trong `cwd` |
| `<leader>sw` | Grep chính **từ dưới con trỏ** (hoặc vùng đang bôi đen ở Visual mode) |
| `<leader>sB` | Grep chỉ trong các **buffer đang mở** |
| `<leader>ss` / `<leader>sS` | Tìm hàm/class/symbol trong file hiện tại / toàn workspace (LSP) |
| `<leader>sR` | Mở lại cửa sổ tìm kiếm vừa dùng trước đó (Resume) |

**Mẹo ngay trong cửa sổ tìm kiếm (Snacks Picker):**
- `Alt + h`: bật/tắt file ẩn (dotfiles)
- `Alt + i`: bật/tắt file trong `.gitignore`
- `Alt + c`: chuyển đổi giữa thư mục Root dự án và `cwd`
- `<C-q>`: đẩy toàn bộ kết quả vào Quickfix List để duyệt lần lượt bằng `]q` / `[q`

---

## 5. Thay thế chuỗi (Replace Strings)

### A. Trong file hiện tại (Local Replace)

| Cách làm | Tác dụng |
|---|---|
| `:%s/cũ/mới/g` | Thay **toàn bộ** `cũ` → `mới` trong cả file |
| `:%s/cũ/mới/gc` | Thay toàn bộ nhưng **hỏi xác nhận** từng chỗ (`y`: có, `n`: bỏ qua, `a`: thay hết, `q`: dừng) |
| `:%s/\<cũ\>/mới/g` | Chỉ thay **đúng nguyên từ** (không thay trúng từ dài hơn) |
| Bôi đen bằng `V` rồi `:s/cũ/mới/g` | Chỉ thay trong **vùng đang chọn** |
| `*` → `cgn` → gõ từ mới → `<Esc>` → `.` | **Mẹo cực nhanh**: tìm từ dưới con trỏ, sửa lần đầu bằng `cgn`, sau đó cứ nhấn `.` để thay từng chỗ tiếp theo (hoặc `n` để bỏ qua) |

*(Mẹo: nếu chuỗi có dấu `/`, dùng ký tự khác làm dấu ngăn cách như `:%s#http://a#https://b#g`.)*

### B. Trên nhiều file toàn dự án (Global Replace)

1. **Đổi tên biến / hàm / class thông minh (khuyên dùng cho code):**
   - Đặt con trỏ vào tên biến/hàm → bấm **`<leader>cr`** (LSP Rename) → nhập tên mới → `Enter`. Nó tự đổi đúng ngữ cảnh trên mọi file liên quan.
2. **Tìm & thay thế text/regex hàng loạt (`grug-far.nvim`):**
   - Bấm **`<leader>sr`** (có thể bôi đen từ trước khi bấm).
   - Điền vào các ô:
     - **Search**: chuỗi cần tìm
     - **Replace**: chuỗi thay thế
     - **Files Filter**: lọc đuôi file (ví dụ `*.py`, hoặc xóa trống để tìm mọi file)
   - Xem preview trực tiếp phía dưới, bấm `?` trong cửa sổ `grug-far` để xem phím thực thi thay thế (mặc định là `\r` — `<localleader>r`).

---

## 6. Quản lý Buffer (file đang mở)

| Phím tắt | Tác dụng |
|---|---|
| `Shift + h` / `Shift + l` | Chuyển sang buffer trái / phải |
| `<leader>,` | Mở danh sách các buffer đang mở |
| `<leader>bb` hoặc ``<leader>` `` | Qua lại nhanh giữa 2 file vừa xem |
| `<leader>bd` | Đóng buffer hiện tại (không làm vỡ layout split) |
| `<leader>bo` | Đóng tất cả các buffer khác |

---

## 7. Điều hướng & Sửa code (LSP)

| Phím tắt | Tác dụng |
|---|---|
| `gd` | Đi tới định nghĩa (Go to Definition) |
| `gr` | Xem tất cả nơi tham chiếu (References) |
| `K` | Xem tài liệu / type của hàm hoặc biến |
| `<C-o>` / `<C-i>` | Quay lại / tiến tới vị trí con trỏ trước khi nhảy `gd` |
| `<leader>ca` | Code Action (auto import, quick fix...) |
| `<leader>cf` | Format code |
| `]d` / `[d` (hoặc `]e` / `[e`) | Nhảy tới cảnh báo / lỗi tiếp theo / trước đó |
| `<leader>xx` | Mở danh sách toàn bộ lỗi/cảnh báo (Trouble) |

---

## 8. Chỉnh sửa văn bản nhanh (Vim Motions)

| Phím tắt | Tác dụng |
|---|---|
| `Alt + j` / `Alt + k` | Đẩy dòng hiện tại (hoặc vùng đang chọn) xuống / lên |
| `gcc` | Comment / bỏ comment dòng hiện tại (`gc` ở Visual mode) |
| `ciw` / `diw` / `yiw` | Sửa / xóa / copy **nguyên từ** dưới con trỏ |
| `ci"` / `ci(` / `ci{` | Sửa toàn bộ nội dung **bên trong** dấu `"..."`, `(...)`, `{...}` |
| `<` / `>` (Visual mode) | Thụt lề trái / phải (tự giữ vùng chọn để bấm nhiều lần) |
| `<C-s>` | Lưu file (dùng được ở cả Normal & Insert mode) |
| `u` / `<C-r>` | Undo / Redo |
| `.` | Lặp lại thao tác chỉnh sửa gần nhất |

---

## 9. Explorer, Terminal & Git

| Phím tắt | Tác dụng |
|---|---|
| `<leader>e` | Bật/tắt thanh cây thư mục (Snacks Explorer) |
| `I` *(trong Explorer)* | Bật/tắt hiển thị file trong `.gitignore` (mặc định đã bật) |
| `H` *(trong Explorer)* | Bật/tắt hiển thị file ẩn bắt đầu bằng `.` (mặc định đã bật) |
| `<C-/>` | Bật/tắt Terminal nổi ngay trong Neovim |
| `<leader>gg` | Mở **Lazygit** |
| `<leader>gs` | Xem Git Status |
| `]h` / `[h` | Nhảy tới đoạn code thay đổi (git hunk) tiếp theo / trước đó |

---

## 10. Debug Python (DAP + debugpy)

| Phím tắt | Tác dụng |
|---|---|
| `<leader>cv` | Chọn VirtualEnv (`:VenvSelect`) |
| `<leader>db` | Bật/tắt breakpoint tại dòng hiện tại |
| `<leader>dB` | Đặt breakpoint có điều kiện |
| `<leader>dc` | Chạy / Tiếp tục (Continue) |
| `<leader>da` | Chạy kèm tham số dòng lệnh |
| `<leader>dO` | Step Over (qua dòng) |
| `<leader>di` | Step Into (vào trong hàm) |
| `<leader>do` | Step Out (thoát khỏi hàm) |
| `<leader>dC` | Run to Cursor |
| `<leader>de` | Eval biểu thức dưới con trỏ / vùng visual |
| `<leader>dr` | Bật/tắt REPL |
| `<leader>du` | Bật/tắt giao diện DAP UI |
| `<leader>dt` | Terminate (dừng debug) |
| `<leader>dPt` | Debug test method tại con trỏ |
| `<leader>dPc` | Debug test class tại con trỏ |

---

## 11. Xử lý Git Conflict 3 khung (diffview.nvim)

*(Giao diện 3-way giống IntelliJ IDEA: cột trái `OURS` | giữa `RESULT` | phải `THEIRS` + danh sách file bên trái.)*

| Phím tắt | Tác dụng |
|---|---|
| `<leader>gv` | Mở Diffview (`:DiffviewOpen`) — tự vào chế độ 3-way nếu đang có conflict |
| `<leader>gV` | Đóng Diffview (`:DiffviewClose`) |
| `<leader>gH` | Xem lịch sử Git của file hiện tại (`:DiffviewFileHistory %`) |
| `]x` / `[x` *(trong Diffview)* | Nhảy tới conflict **tiếp theo** / **trước đó** |
| `<leader>co` / `<leader>ct` | Chọn **OURS** (trái) / **THEIRS** (phải) cho conflict hiện tại |
| `<leader>ca` / `<leader>cb` | Giữ **cả hai** (`all`) / chọn **BASE** |
| `dx` | Xóa vùng conflict hiện tại |
| `<leader>cO` / `<leader>cT` / `<leader>cA` | Chọn OURS / THEIRS / ALL cho **toàn bộ file** |
| `g?` *(trong Diffview)* | Xem đầy đủ phím tắt của Diffview |

---

## Mẹo khi quên phím

- Nhấn `Space` rồi đợi một chút — **`which-key`** sẽ hiện bảng gợi ý từng nhóm phím.
- Nhấn **`<leader>sk`** để tìm kiếm trực tiếp tên bất kỳ phím tắt nào đang có trong Neovim của bạn.
