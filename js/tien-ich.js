// =====================================================================
// HỌC TOÁN MỖI NGÀY · Tiện ích dùng chung cho các trang ứng dụng
// Cần nạp SAU js/ket-noi.js. KaTeX (nếu trang có công thức) nạp trước.
// =====================================================================

// Chống chèn mã lạ khi hiển thị chữ do người dùng nhập
function anToan(chu) {
  const div = document.createElement('div');
  div.textContent = chu ?? '';
  return div.innerHTML;
}

// "2026-12-05" hoặc thời điểm ISO -> "05/12/2026"
function dinhDangNgay(chuoi) {
  if (!chuoi) return '';
  const [n, t, ng] = String(chuoi).slice(0, 10).split('-');
  return `${ng}/${t}/${n}`;
}

// Thời điểm bất kỳ -> ngày theo giờ Việt Nam, dạng "2026-12-05"
function ngayVN(thoiDiem) {
  const d = new Date(new Date(thoiDiem).getTime() + 7 * 3600 * 1000);
  return d.toISOString().slice(0, 10);
}

// Số ngày học liên tiếp tính tới hôm nay (hôm nay chưa học thì tính tới hôm qua)
function chuoiNgayHoc(dsThoiDiem) {
  const ngay = new Set(dsThoiDiem.map(ngayVN));
  const truLuiNgay = (chuoi) => ngayVN(new Date(chuoi + 'T12:00:00+07:00').getTime() - 24 * 3600 * 1000);
  let hienTai = ngayVN(Date.now());
  if (!ngay.has(hienTai)) hienTai = truLuiNgay(hienTai);
  let dem = 0;
  while (ngay.has(hienTai)) { dem++; hienTai = truLuiNgay(hienTai); }
  return dem;
}

// Vẽ công thức trong $...$ bằng KaTeX (nếu trang có nạp KaTeX)
function veCongThuc(phanTu) {
  if (typeof renderMathInElement !== 'function') return;
  renderMathInElement(phanTu, {
    delimiters: [{ left: '$$', right: '$$', display: true }, { left: '$', right: '$', display: false }],
    throwOnError: false
  });
}
function latexHTML(latex) {
  if (typeof katex === 'undefined') return anToan(latex);
  return katex.renderToString(String(latex), { throwOnError: false });
}
function diemDep(diem) {
  return diem === null || diem === undefined ? '—' : String(Math.round(diem * 100) / 100).replace('.', ',');
}

// Bắt buộc đăng nhập: trả về phiên, hoặc chuyển sang trang đăng nhập
async function canDangNhap() {
  const { data: { session } } = await db.auth.getSession();
  if (!session) { location.href = 'dang-nhap.html'; return null; }
  return session;
}

// Thanh menu chung, đánh dấu trang đang xem
const LOGO_PI = `<svg width="36" height="36" viewBox="0 0 48 48" aria-hidden="true">
  <defs><linearGradient id="lg3" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFC93C"/><stop offset="1" stop-color="#FF7A1A"/></linearGradient></defs>
  <rect x="2" y="2" width="44" height="44" rx="13" fill="url(#lg3)"/>
  <g stroke="#fff" stroke-width="3" stroke-linecap="round">
    <line x1="24" y1="7" x2="24" y2="12"/><line x1="10" y1="14" x2="13.5" y2="17.5"/><line x1="38" y1="14" x2="34.5" y2="17.5"/>
    <line x1="6" y1="28" x2="10.5" y2="28"/><line x1="42" y1="28" x2="37.5" y2="28"/>
  </g>
  <circle cx="24" cy="29" r="11" fill="#fff"/>
  <text x="24" y="34.5" text-anchor="middle" font-family="Georgia, serif" font-size="17" font-weight="700" fill="#FF7A1A">π</text>
</svg>`;

async function veThanhMenu(laGiaoVien = false) {
  const trang = location.pathname.split('/').pop() || 'index.html';
  const links = [
    ['bai-hom-nay.html', 'Luyện theo chủ đề'],
    ['thi-thu.html', 'Thi thử'],
    ['tien-do.html', 'Tiến độ'],
    // Khi đưa trang Soạn đề lên, thêm ['soan-de.html', 'Soạn đề'] vào danh sách dưới đây
    ...(laGiaoVien ? [['giao-vien.html', 'Lớp của tôi'], ['quan-li-de.html', 'Quản lí đề'], ['tro-li.html', '🤖 Trợ lí AI']] : []),
    ['tai-khoan.html', 'Tài khoản']
  ];
  const nav = document.createElement('header');
  nav.className = 'nav';
  nav.innerHTML = `<div class="nav-inner">
      <a href="index.html" class="logo">${LOGO_PI}<span>Học toán <b>mỗi ngày</b></span></a>
      <nav class="nav-links">${links.map(([href, chu]) =>
        `<a href="${href}" class="${href === trang ? 'dang-xem' : ''}">${chu}</a>`).join('')}</nav>
    </div>`;
  document.body.prepend(nav);
}

// Lấy hồ sơ của người đang đăng nhập
async function layHoSo(session) {
  const { data } = await db.from('profiles').select('id, ho_ten, vai_tro, goi').eq('id', session.user.id).single();
  return data || { id: session.user.id, ho_ten: '', vai_tro: 'hoc_sinh', goi: 'mien_phi' };
}

// Gọi hàm chấm bài trên Supabase cho một bài làm
async function chamMotBai(id) {
  const { data, error } = await db.functions.invoke('cham-bai', { body: { id } });
  if (error) {
    let chiTiet = error.message;
    try { const j = await error.context.json(); if (j && j.loi) chiTiet = j.loi; } catch (_) { /* giữ thông báo gốc */ }
    throw new Error(chiTiet);
  }
  return data;
}

// Tên hiển thị của khối lớp (lớp 5 là lớp chất lượng cao)
function tenLop(l) {
  if (!l) return 'Chung';
  return Number(l) === 5 ? 'Lớp 5 CLC' : `Lớp ${l}`;
}
