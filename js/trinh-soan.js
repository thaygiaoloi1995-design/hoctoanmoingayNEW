// =====================================================================
// HỌC TOÁN MỖI NGÀY · Ô viết lời giải từng bước (MathLive) dùng chung
// Cách dùng:  const o = TrinhSoan.tao(document.getElementById('khung'));
//             o.layBuoc()  -> mảng LaTeX các bước (bỏ dòng trống)
//             o.conOTrong() -> số thứ tự bước còn ô □ chưa điền (0 = không)
//             o.xoaHet()   -> làm mới về 1 bước trống
// Trang cần nạp MathLive và KaTeX trước file này.
// =====================================================================
const TrinhSoan = (() => {
  const NHOM_KY_HIEU = {
    'Cơ bản': [
      ['Phân số', '\\frac{#@}{#?}'], ['Căn bậc hai', '\\sqrt{#0}'], ['Căn bậc n', '\\sqrt[#?]{#0}'],
      ['Bình phương', '#@^{2}'], ['Lũy thừa', '#@^{#?}'], ['Chỉ số dưới', '#@_{#?}'],
      ['Ngoặc tròn', '\\left(#0\\right)'], ['Ngoặc vuông', '\\left[#0\\right]'], ['Giá trị tuyệt đối', '\\left|#0\\right|'],
      ['Cộng trừ', '\\pm'], ['Nhân', '\\times'], ['Chia', '\\div'], ['Chấm nhân', '\\cdot'],
      ['Khác', '\\ne'], ['Xấp xỉ', '\\approx'], ['Nhỏ hơn hoặc bằng', '\\le'], ['Lớn hơn hoặc bằng', '\\ge'],
      ['Phần trăm', '\\%'], ['Vô cực', '\\infty']
    ],
    'Đại số': [
      ['Hệ 2 phương trình', '\\begin{cases}#0\\\\#?\\end{cases}'],
      ['Hệ 3 phương trình', '\\begin{cases}#0\\\\#?\\\\#?\\end{cases}'],
      ['Hoặc (ngoặc vuông)', '\\left[\\begin{array}{l}#0\\\\#?\\end{array}\\right.'],
      ['Suy ra', '\\Rightarrow'], ['Tương đương', '\\Leftrightarrow'], ['Mũi tên', '\\to'],
      ['Delta', '\\Delta'], ["Delta phẩy", "\\Delta'"], ['Nghiệm x₁, x₂', 'x_{1,2}'],
      ['Logarit cơ số', '\\log_{#?}\\left(#0\\right)'], ['Logarit tự nhiên', '\\ln\\left(#0\\right)'], ['Mũ e', 'e^{#?}'],
      ['Giai thừa', '#@!'], ['Tổ hợp', 'C_{#?}^{#?}'], ['Chỉnh hợp', 'A_{#?}^{#?}'],
      ['Tổng sigma', '\\sum_{#?}^{#?}'], ['Phần nguyên', '\\left\\lfloor #0\\right\\rfloor']
    ],
    'Hình học': [
      ['Góc', '\\angle'], ['Góc có mũ', '\\widehat{#0}', '\\widehat{ABC}'], ['Tam giác', '\\triangle'],
      ['Độ', '^{\\circ}', '60^{\\circ}'], ['Vuông góc', '\\perp'], ['Song song', '\\parallel'],
      ['Đồng dạng', '\\backsim'], ['Bằng nhau (trùng khít)', '\\cong'],
      ['Đoạn thẳng', '\\overline{#0}', '\\overline{AB}'], ['Vectơ', '\\overrightarrow{#0}', '\\overrightarrow{AB}'], ['Độ dài vectơ', '\\left|\\overrightarrow{#0}\\right|', '|\\overrightarrow{AB}|'],
      ['Cung', '\\overset{\\frown}{#0}', '\\overset{\\frown}{AB}'], ['Đường tròn', '\\odot'], ['Hình vuông', '\\square'],
      ['Thuộc', '\\in'], ['Giao', '\\cap'], ['Phẩy (A phẩy)', "#@'", "A'"],
      ['Pi', '\\pi'], ['Tích vô hướng', '\\overrightarrow{#0}\\cdot\\overrightarrow{#?}', '\\vec{a}\\cdot\\vec{b}']
    ],
    'Tập hợp & logic': [
      ['Thuộc', '\\in'], ['Không thuộc', '\\notin'], ['Tập con', '\\subset'], ['Không là tập con', '\\not\\subset'],
      ['Tập con hoặc bằng', '\\subseteq'], ['Giao', '\\cap'], ['Hợp', '\\cup'], ['Hiệu', '\\setminus'],
      ['Tập rỗng', '\\varnothing'], ['Tập hợp', '\\left\\{#0\\right\\}'],
      ['Số tự nhiên', '\\mathbb{N}'], ['Số tự nhiên khác 0', '\\mathbb{N}^*'], ['Số nguyên', '\\mathbb{Z}'],
      ['Số hữu tỉ', '\\mathbb{Q}'], ['Số thực', '\\mathbb{R}'],
      ['Đoạn', '\\left[#0;#?\\right]'], ['Khoảng', '\\left(#0;#?\\right)'], ['Nửa khoảng', '\\left[#0;#?\\right)'],
      ['Với mọi', '\\forall'], ['Tồn tại', '\\exists'], ['Phủ định', '\\overline{#0}', '\\overline{P}']
    ],
    'Lượng giác & giải tích': [
      ['sin', '\\sin'], ['cos', '\\cos'], ['tan', '\\tan'], ['cot', '\\cot'], ['sin bình phương', '\\sin^2'],
      ['Giới hạn', '\\lim_{#?\\to#?}'], ['x dần tới vô cực', 'x\\to+\\infty'],
      ['Đạo hàm', "#@'"], ["f'(x)", "f'\\left(x\\right)"],
      ['Tích phân', '\\int_{#?}^{#?}#0\\,dx'], ['Nguyên hàm', '\\int #0\\,dx'],
      ['Dấu tích phân', '\\int'], ['dx', '\\,dx'], ['Vô cực', '\\infty']
    ],
    'Từ nối': [
      ['hoặc', '\\text{ hoặc }'], ['và', '\\text{ và }'], ['vậy', '\\text{Vậy }'], ['nên', '\\text{ nên }'],
      ['với', '\\text{ với }'], ['khi', '\\text{ khi }'], ['(loại)', '\\text{ (loại)}'], ['(thỏa mãn)', '\\text{ (thỏa mãn)}'],
      ['Tập nghiệm', 'S=\\left\\{#0\\right\\}'], ['Chữ tự do', '\\text{#0}']
    ],
    'Chữ Hy Lạp': [
      ['alpha', '\\alpha'], ['beta', '\\beta'], ['gamma', '\\gamma'], ['delta', '\\delta'],
      ['epsilon', '\\varepsilon'], ['theta', '\\theta'], ['lambda', '\\lambda'], ['mu', '\\mu'],
      ['pi', '\\pi'], ['rho', '\\rho'], ['sigma', '\\sigma'], ['phi', '\\varphi'], ['omega', '\\omega'],
      ['Delta', '\\Delta'], ['Omega', '\\Omega'], ['Sigma', '\\Sigma']
    ]
  };

  const PHIM_TAT = {
    goc: '\\angle', tamgiac: '\\triangle', vuong: '\\perp', songsong: '\\parallel',
    dongdang: '\\backsim', bangnhau: '\\cong', vecto: '\\overrightarrow{#?}',
    thuoc: '\\in', ngoai: '\\notin', tapcon: '\\subset', giao: '\\cap', hop: '\\cup', rong: '\\varnothing',
    suyra: '\\Rightarrow', tuongduong: '\\Leftrightarrow', xapxi: '\\approx', khac: '\\ne',
    voimoi: '\\forall', tontai: '\\exists',
    hoac: '\\text{ hoặc }', loai: '\\text{ (loại)}', thoaman: '\\text{ (thỏa mãn)}'
  };

  let daCaiBanPhim = false;
  function caiBanPhimAo() {
    if (daCaiBanPhim || !window.mathVirtualKeyboard) return;
    daCaiBanPhim = true;
    const thanhHang = (ds) => {
      const hang = [];
      for (let i = 0; i < ds.length; i += 7) hang.push(ds.slice(i, i + 7).map(([ten, latex]) => ({ latex, tooltip: ten })));
      return hang;
    };
    window.mathVirtualKeyboard.layouts = [
      'numeric', 'symbols',
      { label: 'Hình học', tooltip: 'Ký hiệu hình học', rows: thanhHang(NHOM_KY_HIEU['Hình học']) },
      { label: 'Tập hợp', tooltip: 'Tập hợp và logic', rows: thanhHang(NHOM_KY_HIEU['Tập hợp & logic']) },
      'alphabetic', 'greek'
    ];
  }

  function veNut(latex, hinhNut) {
    const mau = hinhNut || latex.replace(/#@|#0/g, 'a').replace(/#\?/g, 'b');
    return typeof katex !== 'undefined' ? katex.renderToString(mau, { throwOnError: false }) : mau;
  }

  function tao(khung) {
    khung.classList.add('trinh-soan');
    khung.innerHTML = `
      <button type="button" class="ts-mo-bang">⌨ Ký hiệu</button>
      <div class="ts-bang" hidden><div class="ts-tab"></div><div class="ts-nut"></div></div>
      <p class="goi-y-che-do">✍️ Phím <kbd>$</kbd> hoặc <kbd>Space</kbd> 2 lần để chuyển giữa công thức và chữ. Gõ chữ có dấu ô sẽ tự chuyển sang chữ. Bấm <b>🎤</b> để nói lời giải. <b>Kết quả cuối (ví dụ x = 2) nhớ gõ ở chế độ Công thức</b> để máy chấm đọc được.</p>
      <div class="ts-cac-buoc"></div>
      <button type="button" class="ts-them">+ Thêm bước</button>`;
    const cacBuoc = khung.querySelector('.ts-cac-buoc');
    const bang = khung.querySelector('.ts-bang');
    let oDangGo = null;

    function danhSo() {
      cacBuoc.querySelectorAll('.ts-buoc').forEach((d, i) => { d.querySelector('.ts-so').textContent = 'Bước ' + (i + 1); });
    }

    function themBuoc(sauDong = null) {
      const dong = document.createElement('div');
      dong.className = 'ts-buoc';
      dong.innerHTML = `<span class="ts-so"></span><math-field placeholder="\\text{Gõ công thức · phím \\$ để viết chữ}"></math-field><button type="button" class="nut-mic" title="Nói lời giải (cả công thức)" aria-label="Nói lời giải">🎤</button><button type="button" class="ts-xoa" aria-label="Xóa bước">✕</button><div class="gn-tam" hidden></div>`;
      if (sauDong && sauDong.nextSibling) cacBuoc.insertBefore(dong, sauDong.nextSibling); else cacBuoc.appendChild(dong);
      const o = dong.querySelector('math-field');
      let nutCheDo = null;
      if (typeof GoChu !== 'undefined') { nutCheDo = GoChu.taoNut(); o.before(nutCheDo); }
      if (typeof GiongNoi !== 'undefined') GiongNoi.ganNut(o, dong.querySelector('.nut-mic'), dong.querySelector('.gn-tam'));
      else dong.querySelector('.nut-mic').remove();
      customElements.whenDefined('math-field').then(() => {
        o.inlineShortcuts = { ...o.inlineShortcuts, ...PHIM_TAT }; caiBanPhimAo();
        if (nutCheDo) GoChu.gan(o, nutCheDo);
      });
      o.addEventListener('focusin', () => (oDangGo = o));
      o.addEventListener('keydown', (e) => {
        if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); themBuoc(dong); }
        else if (e.key === 'Backspace' && o.value === '' && cacBuoc.children.length > 1) {
          e.preventDefault();
          const ben = dong.previousElementSibling || dong.nextElementSibling;
          dong.remove(); danhSo(); ben.querySelector('math-field').focus();
        }
      }, { capture: true });
      dong.querySelector('.ts-xoa').addEventListener('click', () => {
        if (cacBuoc.children.length === 1) { o.value = ''; return; }
        dong.remove(); danhSo();
      });
      danhSo();
      if (sauDong) o.focus();
      return o;
    }

    // Bảng ký hiệu theo nhóm
    const tab = khung.querySelector('.ts-tab'), nut = khung.querySelector('.ts-nut');
    function hienNhom(ten) {
      tab.querySelectorAll('button').forEach(b => b.classList.toggle('active', b.textContent === ten));
      nut.innerHTML = '';
      NHOM_KY_HIEU[ten].forEach(([tenKH, latex, hinhNut]) => {
        const b = document.createElement('button');
        b.type = 'button'; b.title = tenKH; b.innerHTML = veNut(latex, hinhNut);
        b.addEventListener('mousedown', (e) => e.preventDefault());
        b.addEventListener('click', () => {
          const o = oDangGo || cacBuoc.querySelector('math-field');
          o.focus(); o.insert(latex);
        });
        nut.appendChild(b);
      });
    }
    Object.keys(NHOM_KY_HIEU).forEach(ten => {
      const b = document.createElement('button');
      b.type = 'button'; b.textContent = ten;
      b.addEventListener('click', () => hienNhom(ten));
      tab.appendChild(b);
    });
    khung.querySelector('.ts-mo-bang').addEventListener('click', () => {
      bang.hidden = !bang.hidden;
      if (!bang.hidden && !nut.children.length) hienNhom('Cơ bản');
    });
    khung.querySelector('.ts-them').addEventListener('click', () => themBuoc(cacBuoc.lastElementChild));
    themBuoc();

    return {
      layBuoc: () => [...cacBuoc.querySelectorAll('math-field')].map(o => o.value.trim()).filter(Boolean),
      conOTrong: () => { const ds = [...cacBuoc.querySelectorAll('math-field')].map(o => o.value); const i = ds.findIndex(v => v.includes('\\placeholder')); return i + 1; },
      xoaHet: () => { cacBuoc.innerHTML = ''; themBuoc(); },
      khoa: (khoa) => { khung.querySelectorAll('math-field').forEach(o => { o.readOnly = khoa; }); khung.querySelectorAll('button').forEach(b => { b.disabled = khoa; }); }
    };
  }

  return { tao };
})();
