// =====================================================================
// HỌC TOÁN MỖI NGÀY · Giọng nói
//   GiongNoi.hoTro()                 -> trình duyệt có nhận giọng nói không
//   GiongNoi.nghe({ khiTam, khiXong, khiLoi, khiDung }) -> hàm dừng nghe
//   GiongNoi.sangLatex('x bình phương trừ 5 x cộng 6 bằng 0') -> 'x^2-5x+6=0'
//   GiongNoi.ganNut(oMathField, nutMic, oTam)   gắn nút 🎤 cho một ô lời giải
//   GiongNoi.doc(vanBan)             -> đọc to (chuyển văn bản thành giọng nói)
// Nhận giọng nói dùng Web Speech API của trình duyệt (Chrome, Edge, Safari),
// không tốn phí, không gửi gì lên máy chủ của trang.
// =====================================================================
const GiongNoi = (() => {
  const SR = typeof window !== 'undefined' ? (window.SpeechRecognition || window.webkitSpeechRecognition) : null;
  const hoTro = () => !!SR;

  // ------------------------------------------------------------------
  // 1. Bảng cụm từ toán học (viết thường). Cụm dài đặt trước cụm ngắn.
  // ------------------------------------------------------------------
  const CUM = [
    // quan hệ
    ['lớn hơn hoặc bằng', { t: 'rel', v: '\\ge ' }], ['nhỏ hơn hoặc bằng', { t: 'rel', v: '\\le ' }],
    ['bé hơn hoặc bằng', { t: 'rel', v: '\\le ' }], ['lớn hơn', { t: 'rel', v: '>' }],
    ['nhỏ hơn', { t: 'rel', v: '<' }], ['bé hơn', { t: 'rel', v: '<' }],
    ['không bằng', { t: 'rel', v: '\\ne ' }], ['khác', { t: 'rel', v: '\\ne ' }],
    ['xấp xỉ', { t: 'rel', v: '\\approx ' }], ['bằng', { t: 'rel', v: '=' }],
    ['suy ra', { t: 'rel', v: '\\Rightarrow ' }], ['tương đương', { t: 'rel', v: '\\Leftrightarrow ' }],
    ['thuộc', { t: 'rel', v: '\\in ' }], ['không thuộc', { t: 'rel', v: '\\notin ' }],
    ['song song với', { t: 'rel', v: '\\parallel ' }], ['song song', { t: 'rel', v: '\\parallel ' }],
    ['vuông góc với', { t: 'rel', v: '\\perp ' }], ['vuông góc', { t: 'rel', v: '\\perp ' }],
    ['đồng dạng với', { t: 'rel', v: '\\backsim ' }], ['đồng dạng', { t: 'rel', v: '\\backsim ' }],
    // phép toán
    ['cộng trừ', { t: 'op', v: '\\pm ' }], ['cộng', { t: 'op', v: '+' }], ['trừ', { t: 'op', v: '-' }],
    ['nhân với', { t: 'op', v: '\\cdot ' }], ['nhân', { t: 'op', v: '\\cdot ' }],
    ['chia cho', { t: 'op', v: ':' }], ['chia', { t: 'op', v: ':' }],
    ['âm', { t: 'op', v: '-' }],
    // lũy thừa, căn, phân số
    ['bình phương', { t: 'post', v: '^2' }], ['lập phương', { t: 'post', v: '^3' }],
    ['mũ', { t: 'mu' }], ['luỹ thừa', { t: 'mu' }], ['lũy thừa', { t: 'mu' }],
    ['căn bậc hai của', { t: 'can' }], ['căn bậc hai', { t: 'can' }], ['căn bậc 2 của', { t: 'can' }], ['căn bậc 2', { t: 'can' }],
    ['căn bậc ba của', { t: 'can3' }], ['căn bậc ba', { t: 'can3' }], ['căn bậc 3', { t: 'can3' }],
    ['căn của', { t: 'can' }], ['căn', { t: 'can' }],
    ['phân số', { t: 'ps' }], ['tử số', { t: 'tu' }], ['tử', { t: 'tu' }], ['mẫu số', { t: 'mau' }], ['mẫu', { t: 'mau' }],
    ['hết phân số', { t: 'hetps' }], ['hết căn', { t: 'hetcan' }],
    ['phần trăm', { t: 'post', v: '\\%' }], ['phần', { t: 'frac' }], ['trên', { t: 'frac' }],
    ['giá trị tuyệt đối của', { t: 'tuyetdoi' }], ['giá trị tuyệt đối', { t: 'tuyetdoi' }],
    // ngoặc
    ['mở ngoặc vuông', { t: 'open', v: '[' }], ['đóng ngoặc vuông', { t: 'close', v: ']' }],
    ['mở ngoặc nhọn', { t: 'open', v: '\\{' }], ['đóng ngoặc nhọn', { t: 'close', v: '\\}' }],
    ['mở ngoặc', { t: 'open', v: '(' }], ['đóng ngoặc', { t: 'close', v: ')' }],
    // ký hiệu, hằng số
    ['pi', { t: 'atom', v: '\\pi ' }], ['đen ta', { t: 'atom', v: '\\Delta ' }], ['đenta', { t: 'atom', v: '\\Delta ' }],
    ['delta', { t: 'atom', v: '\\Delta ' }], ['vô cùng', { t: 'atom', v: '\\infty ' }],
    ['độ', { t: 'post', v: '^\\circ ' }],
    ['tam giác', { t: 'hinh', v: '\\triangle ' }], ['góc', { t: 'hinh', v: '\\widehat' }],
    ['đoạn thẳng', { t: 'hinh', v: '' }], ['đường thẳng', { t: 'hinh', v: '' }], ['tia', { t: 'hinh', v: '' }],
    ['hình bình hành', { t: 'hinhchu', v: 'hình bình hành' }], ['hình chữ nhật', { t: 'hinhchu', v: 'hình chữ nhật' }],
    ['hình vuông', { t: 'hinhchu', v: 'hình vuông' }], ['hình thoi', { t: 'hinhchu', v: 'hình thoi' }],
    ['hình thang', { t: 'hinhchu', v: 'hình thang' }], ['tứ giác', { t: 'hinhchu', v: 'tứ giác' }],
    ['phẩy', { t: 'phay' }], ['chấm', { t: 'phay' }],
    // nối câu
    ['hoặc', { t: 'noi', v: 'hoặc' }], ['và', { t: 'noi', v: 'và' }],
    // tên biến đọc theo tiếng Việt
    ['ích xì', { t: 'var', v: 'x' }], ['ích', { t: 'var', v: 'x' }], ['i dài', { t: 'var', v: 'y' }],
    ['i gờ rếch', { t: 'var', v: 'y' }], ['i grếch', { t: 'var', v: 'y' }], ['dét', { t: 'var', v: 'z' }],
    ['sin', { t: 'ham', v: '\\sin ' }], ['cos', { t: 'ham', v: '\\cos ' }], ['cốt', { t: 'ham', v: '\\cos ' }],
    ['tan', { t: 'ham', v: '\\tan ' }], ['tang', { t: 'ham', v: '\\tan ' }], ['cot', { t: 'ham', v: '\\cot ' }],
    ['cô tang', { t: 'ham', v: '\\cot ' }], ['log', { t: 'ham', v: '\\log ' }]
  ].sort((a, b) => b[0].split(' ').length - a[0].split(' ').length);

  const SO_CHU = { 'không': '0', 'một': '1', 'hai': '2', 'ba': '3', 'bốn': '4', 'tư': '4', 'năm': '5', 'lăm': '5',
    'sáu': '6', 'bảy': '7', 'bẩy': '7', 'tám': '8', 'chín': '9', 'mười': '10' };
  // Tên chữ cái in hoa (đọc tên điểm): a, bê, xê, đê ...
  const CHU_CAI = { 'a': 'A', 'bê': 'B', 'bờ': 'B', 'b': 'B', 'xê': 'C', 'cờ': 'C', 'c': 'C', 'đê': 'D', 'dê': 'D', 'd': 'D',
    'e': 'E', 'ê': 'E', 'ép': 'F', 'f': 'F', 'giê': 'G', 'gờ': 'G', 'g': 'G', 'hát': 'H', 'hờ': 'H', 'h': 'H', 'i': 'I',
    'ca': 'K', 'k': 'K', 'en lờ': 'L', 'lờ': 'L', 'l': 'L', 'em': 'M', 'mờ': 'M', 'm': 'M', 'en': 'N', 'nờ': 'N', 'n': 'N',
    'ô': 'O', 'o': 'O', 'pê': 'P', 'pờ': 'P', 'p': 'P', 'quy': 'Q', 'q': 'Q', 'rờ': 'R', 'r': 'R', 'ét': 'S', 's': 'S',
    'tê': 'T', 'tờ': 'T', 't': 'T', 'u': 'U', 'vê': 'V', 'v': 'V', 'x': 'X', 'y': 'Y', 'z': 'Z' };

  // ------------------------------------------------------------------
  // 2. Tách câu nói thành các "từ"
  // ------------------------------------------------------------------
  function tachTu(cau) {
    const ra = [];
    String(cau).replace(/[“”"]/g, ' ').split(/\s+/).filter(Boolean).forEach(tu => {
      // tách "5x" -> 5, x ; "x2" -> x, 2 ; "2,5" giữ nguyên ; dấu câu cuối bỏ đi
      const k = tu.match(/\d+(?:[.,]\d+)?|\p{L}+|[+\-=<>*/:^()²³√≤≥≠]/gu) || [];
      k.forEach(x => ra.push(x));
    });
    return ra;
  }

  const KY_HIEU = { '+': { t: 'op', v: '+' }, '-': { t: 'op', v: '-' }, '*': { t: 'op', v: '\\cdot ' }, '/': { t: 'frac' },
    ':': { t: 'op', v: ':' }, '=': { t: 'rel', v: '=' }, '<': { t: 'rel', v: '<' }, '>': { t: 'rel', v: '>' },
    '≤': { t: 'rel', v: '\\le ' }, '≥': { t: 'rel', v: '\\ge ' }, '≠': { t: 'rel', v: '\\ne ' }, '^': { t: 'mu' },
    '²': { t: 'post', v: '^2' }, '³': { t: 'post', v: '^3' }, '√': { t: 'can' }, '(': { t: 'open', v: '(' }, ')': { t: 'close', v: ')' } };

  // ------------------------------------------------------------------
  // 3. Gán loại cho từng từ
  // ------------------------------------------------------------------
  function ganLoai(tu) {
    const thuong = tu.map(x => x.toLowerCase());
    const muc = [];
    let i = 0;
    while (i < tu.length) {
      let khop = null;
      for (const [cum, loai] of CUM) {
        const n = cum.split(' ').length;
        if (thuong.slice(i, i + n).join(' ') === cum) { khop = [n, loai]; break; }
      }
      if (khop) { muc.push({ ...khop[1], goc: tu.slice(i, i + khop[0]).join(' ') }); i += khop[0]; continue; }
      const x = tu[i], xt = thuong[i];
      if (KY_HIEU[x]) muc.push({ ...KY_HIEU[x], goc: x });
      else if (/^\d+([.,]\d+)?$/.test(x)) muc.push({ t: 'num', v: x.replace(/[.,]/, '{,}'), goc: x });
      else if (SO_CHU[xt] !== undefined) muc.push({ t: 'sochu', v: SO_CHU[xt], goc: x });
      else if (/^[a-z]$/i.test(x)) muc.push({ t: 'var', v: x, goc: x });
      else if (/^[A-Z]{2,4}$/.test(x)) muc.push({ t: 'diem', v: x, goc: x });
      else muc.push({ t: 'chu', v: x, goc: x });
      i++;
    }
    // "mười lăm", "hai mươi lăm"... -> số
    for (let k = 0; k < muc.length; k++) {
      if (muc[k].t === 'sochu' && muc[k + 1] && /^(mươi|mười)$/i.test(muc[k + 1].goc)) {
        let so = Number(muc[k].v) * 10, n = 2;
        if (muc[k + 2] && muc[k + 2].t === 'sochu' && Number(muc[k + 2].v) < 10) { so += Number(muc[k + 2].v); n = 3; }
        muc.splice(k, n, { t: 'sochu', v: String(so), goc: muc.slice(k, k + n).map(m => m.goc).join(' ') });
      } else if (muc[k].t === 'sochu' && muc[k].v === '10' && muc[k + 1] && muc[k + 1].t === 'sochu' && Number(muc[k + 1].v) < 10) {
        muc.splice(k, 2, { t: 'sochu', v: String(10 + Number(muc[k + 1].v)), goc: muc[k].goc + ' ' + muc[k + 1].goc });
      }
    }
    // Số đọc bằng chữ chỉ là số khi đứng cạnh phần toán học
    const laToan = m => m && !['chu', 'sochu', 'noi', 'hinhchu'].includes(m.t);
    muc.forEach((m, k) => {
      if (m.t === 'sochu') {
        if (laToan(muc[k - 1]) || laToan(muc[k + 1])) { m.t = 'num'; } else { m.t = 'chu'; m.v = m.goc; }
      }
    });
    // "trên", "phần", "khác", "thuộc"... chỉ là toán khi đứng giữa hai phần toán
    muc.forEach((m, k) => {
      if ((m.t === 'frac' || (m.t === 'rel' && /^(khác|thuộc)$/i.test(m.goc))) && !(laToan(muc[k - 1]) && laToan(muc[k + 1]))) {
        m.t = 'chu'; m.v = m.goc;
      }
      if (m.t === 'op' && m.goc.toLowerCase() === 'âm' && !(laToan(muc[k + 1]))) { m.t = 'chu'; m.v = m.goc; }
    });
    // Sau "tam giác", "góc", "đoạn thẳng"...: các chữ cái là tên điểm (in hoa)
    for (let k = 0; k < muc.length; k++) {
      if (muc[k].t !== 'hinh' && muc[k].t !== 'hinhchu') continue;
      let ten = '', j = k + 1;
      while (j < muc.length && ten.length < 4) {
        const g = muc[j].goc.toLowerCase();
        if (muc[j].t === 'diem') { ten += muc[j].v; j++; continue; }
        if (/^[a-z]{1,4}$/i.test(muc[j].goc) && muc[j].t !== 'ham') { ten += muc[j].goc.toUpperCase(); j++; continue; }
        if (CHU_CAI[g] && muc[j].t !== 'rel') { ten += CHU_CAI[g]; j++; continue; }
        break;
      }
      if (ten) {
        muc.splice(k + 1, j - k - 1, { t: 'diem', v: ten, goc: ten });
      }
    }
    return muc;
  }

  // ------------------------------------------------------------------
  // 4. Ghép thành LaTeX
  // ------------------------------------------------------------------
  function sangLatex(cau) {
    const muc = ganLoai(tachTu(cau));
    let i = 0;
    const ra = [];               // các mảnh LaTeX
    let chuDangGhep = [];        // các từ thường đang chờ đưa vào \text{}
    let sauToan = false;

    const dayChu = () => {
      if (!chuDangGhep.length) return;
      const s = chuDangGhep.join(' ');
      ra.push({ chu: true, s });
      chuDangGhep = [];
    };

    // Đọc một "khối" toán học: số, biến, ngoặc, căn, phân số...
    function docKhoi() {
      const m = muc[i];
      if (!m) return '';
      if (m.t === 'num' || m.t === 'atom') { i++; return m.v; }
      if (m.t === 'var') {
        i++;
        // x 1, x 2 -> x_1, x_2
        if (muc[i] && muc[i].t === 'num' && /^[1-3]$/.test(muc[i].v) && /^[xyz]$/i.test(m.v) &&
            (!muc[i + 1] || ['rel', 'op', 'noi', 'chu'].includes(muc[i + 1].t))) { const c = muc[i].v; i++; return `${m.v}_${c}`; }
        return m.v;
      }
      if (m.t === 'diem') { i++; return m.v; }
      if (m.t === 'open') {
        i++;
        const trong = docBieuThuc(['close']);
        const dong = muc[i] && muc[i].t === 'close' ? muc[i++].v : ({ '(': ')', '[': ']', '\\{': '\\}' }[m.v]);
        return `${m.v === '(' ? '\\left(' : m.v === '[' ? '\\left[' : '\\left\\{'}${trong}${dong === ')' ? '\\right)' : dong === ']' ? '\\right]' : '\\right\\}'}`;
      }
      if (m.t === 'can' || m.t === 'can3') {
        i++;
        // "căn của mở ngoặc ... đóng ngoặc" hoặc "căn ... hết căn"; mặc định lấy một khối
        let trong;
        const coHet = muc.slice(i).some(x => x.t === 'hetcan');
        if (coHet) { trong = docBieuThuc(['hetcan']); if (muc[i] && muc[i].t === 'hetcan') i++; }
        else if (muc[i] && muc[i].t === 'open') { const k = docKhoi(); trong = k.replace(/^\\left\(|\\right\)$/g, ''); }
        else trong = docLuyThua();
        return m.t === 'can3' ? `\\sqrt[3]{${trong}}` : `\\sqrt{${trong}}`;
      }
      if (m.t === 'tuyetdoi') {
        i++;
        const trong = muc[i] && muc[i].t === 'open' ? docKhoi().replace(/^\\left\(|\\right\)$/g, '') : docLuyThua();
        return `\\left|${trong}\\right|`;
      }
      if (m.t === 'ps') {           // phân số tử ... mẫu ...
        i++;
        if (muc[i] && muc[i].t === 'tu') i++;
        const tu = docBieuThuc(['mau']);
        if (muc[i] && muc[i].t === 'mau') i++;
        const mau = docBieuThuc(['hetps', 'rel', 'noi', 'chu']);
        if (muc[i] && muc[i].t === 'hetps') i++;
        return `\\frac{${tu}}{${mau}}`;
      }
      if (m.t === 'ham') {
        i++;
        return m.v + docLuyThua();
      }
      if (m.t === 'hinh') {
        i++;
        const ten = muc[i] && muc[i].t === 'diem' ? muc[i++].v : '';
        if (m.v === '\\widehat') return ten ? `\\widehat{${ten}}` : '\\angle ';
        return m.v + ten;
      }
      return '';
    }

    // Khối kèm lũy thừa / độ / phần trăm phía sau
    function docLuyThua() {
      let k = docKhoi();
      while (muc[i] && (muc[i].t === 'post' || muc[i].t === 'mu')) {
        if (muc[i].t === 'post') { k += muc[i].v; i++; }
        else { i++; const s = docKhoi(); k += `^{${s}}`; }
      }
      // 2 phẩy 5 -> 2,5
      if (muc[i] && muc[i].t === 'phay' && muc[i + 1] && muc[i + 1].t === 'num' && /^\d+$/.test(k)) { k += '{,}' + muc[i + 1].v; i += 2; }
      return k;
    }

    // Tích các khối đứng liền nhau và phân số "a phần b"
    function docTich() {
      let s = docLuyThua();
      while (muc[i]) {
        const m = muc[i];
        if (m.t === 'frac') { i++; const mau = docLuyThua(); s = `\\frac{${s}}{${mau}}`; continue; }
        if (['num', 'var', 'atom', 'open', 'can', 'can3', 'ps', 'ham', 'tuyetdoi', 'hinh', 'diem'].includes(m.t)) {
          s += docLuyThua(); continue;
        }
        break;
      }
      return s;
    }

    // Biểu thức: các tích nối bằng + - · : và quan hệ, dừng ở loại trong "dung"
    function docBieuThuc(dung) {
      let s = '';
      while (muc[i] && !dung.includes(muc[i].t)) {
        const m = muc[i];
        if (m.t === 'op' || m.t === 'rel') { s += m.v; i++; continue; }
        if (m.t === 'chu' || m.t === 'noi' || m.t === 'hinhchu' || m.t === 'close' || m.t === 'tu' || m.t === 'mau' || m.t === 'hetps' || m.t === 'hetcan') break;
        const t = docTich();
        if (!t) { i++; continue; }
        s += t;
      }
      return s;
    }

    while (i < muc.length) {
      const m = muc[i];
      if (m.t === 'chu' || m.t === 'hinhchu' || (m.t === 'noi')) {
        if (m.t === 'noi') { dayChu(); ra.push({ chu: true, s: m.v, noi: true }); i++; continue; }
        if (m.t === 'hinhchu') {
          chuDangGhep.push(m.v); i++;
          if (muc[i] && muc[i].t === 'diem') { dayChu(); ra.push({ s: muc[i].v }); i++; }
          continue;
        }
        chuDangGhep.push(m.v); i++; continue;
      }
      if (['phay', 'tu', 'mau', 'hetps', 'hetcan', 'close'].includes(m.t)) { i++; continue; }
      dayChu();
      const truoc = i;
      const s = docBieuThuc([]);
      if (i === truoc) { i++; continue; }
      if (s) ra.push({ s });
    }
    dayChu();

    // Nối các mảnh: chữ đặt trong \text{...} kèm dấu cách hai bên
    let kq = '';
    ra.forEach((p, k) => {
      if (p.chu) {
        const truoc = k > 0 ? ' ' : '';
        const sau = k < ra.length - 1 ? ' ' : '';
        kq += `\\text{${truoc}${p.s}${sau}}`;
      } else kq += p.s;
    });
    return kq;
  }

  // ------------------------------------------------------------------
  // 5. Nghe giọng nói
  // ------------------------------------------------------------------
  let dangNghe = null;
  function nghe({ khiTam, khiXong, khiLoi, khiDung } = {}) {
    if (!SR) { khiLoi && khiLoi('Trình duyệt này chưa hỗ trợ nhận giọng nói. Em dùng Chrome hoặc Edge nhé.'); return () => {}; }
    if (dangNghe) { try { dangNghe.stop(); } catch (_) {} }
    const r = new SR();
    r.lang = 'vi-VN';
    r.interimResults = true;
    r.continuous = false;
    r.maxAlternatives = 1;
    let cuoi = '';
    r.onresult = (e) => {
      let tam = '';
      for (let k = e.resultIndex; k < e.results.length; k++) {
        const t = e.results[k][0].transcript;
        if (e.results[k].isFinal) cuoi += t + ' '; else tam += t;
      }
      khiTam && khiTam((cuoi + tam).trim());
    };
    r.onerror = (e) => {
      const LOI = { 'not-allowed': 'Chưa được phép dùng micro. Bấm vào biểu tượng ổ khóa trên thanh địa chỉ để cho phép micro.',
        'no-speech': 'Không nghe thấy gì. Em bấm 🎤 rồi nói lại nhé.', 'audio-capture': 'Không tìm thấy micro.',
        'network': 'Cần kết nối mạng để nhận giọng nói.' };
      khiLoi && khiLoi(LOI[e.error] || ('Lỗi nhận giọng nói: ' + e.error));
    };
    r.onend = () => { dangNghe = null; if (cuoi.trim()) khiXong && khiXong(cuoi.trim()); khiDung && khiDung(); };
    try { r.start(); dangNghe = r; } catch (e) { khiLoi && khiLoi('Không bật được micro: ' + e.message); }
    return () => { try { r.stop(); } catch (_) {} };
  }

  // ------------------------------------------------------------------
  // 6. Gắn nút 🎤 cho một ô lời giải (math-field)
  // ------------------------------------------------------------------
  function ganNut(o, nut, oTam) {
    if (!hoTro()) {
      nut.title = 'Trình duyệt này chưa hỗ trợ nói. Hãy dùng Chrome hoặc Edge.';
      nut.classList.add('khong-ho-tro');
    }
    let dung = null;
    const hien = (s, loai) => { if (!oTam) return; oTam.hidden = !s; oTam.textContent = s || ''; oTam.className = 'gn-tam ' + (loai || ''); };
    nut.addEventListener('mousedown', e => e.preventDefault());
    nut.addEventListener('click', () => {
      if (!hoTro()) return hien('Trình duyệt này chưa hỗ trợ nhận giọng nói. Hãy mở trang bằng Chrome hoặc Edge.', 'loi');
      if (dung) { dung(); return; }
      nut.classList.add('dang-nghe');
      hien('🎙️ Đang nghe… ví dụ: "x bình phương trừ 4 bằng 0 suy ra x bằng 2 hoặc x bằng trừ 2"');
      dung = nghe({
        khiTam: (s) => hien('🎙️ ' + s),
        khiXong: (s) => {
          const latex = sangLatex(s);
          if (!latex) return;
          o.focus();
          try {
            // đang ở chế độ chữ thì quay về công thức trước khi chèn
            if (o.mode === 'text') o.executeCommand(['switchMode', 'math']);
          } catch (_) {}
          try { o.insert((o.value ? ' ' : '') + latex, { format: 'latex', insertionMode: 'insertAfter', selectionMode: 'after' }); }
          catch (_) { o.value = (o.value || '') + latex; }
          o.dispatchEvent(new Event('input', { bubbles: true }));
          hien('✓ "' + s + '"', 'ok');
          setTimeout(() => hien(''), 4000);
        },
        khiLoi: (s) => hien(s, 'loi'),
        khiDung: () => { nut.classList.remove('dang-nghe'); dung = null; }
      });
    });
  }

  // ------------------------------------------------------------------
  // 7. Đọc to
  // ------------------------------------------------------------------
  // --- Giọng đọc tiếng Việt ---
  // Chrome/Edge nạp danh sách giọng chậm: lần đầu getVoices() thường trả về rỗng,
  // nên phải chờ sự kiện "voiceschanged" rồi mới chọn được giọng tiếng Việt.
  const UU_TIEN = [/HoaiMy/i, /NamMinh/i, /Google.*(Vi|Việt)/i, /Linh/i, /An\b/i, /Vietnam|Việt/i];
  const cacGiongViet = () => ('speechSynthesis' in window ? speechSynthesis.getVoices() : [])
    .filter(v => /^vi([-_]|$)/i.test(v.lang) || /Vietnam|Việt/i.test(v.name))
    .sort((x, y) => {
      const d = g => { const k = UU_TIEN.findIndex(r => r.test(g.name)); return k < 0 ? 99 : k; };
      return d(x) - d(y);
    });
  function layGiongViet(choToiDa = 2500) {
    return new Promise((xong) => {
      if (!('speechSynthesis' in window)) return xong([]);
      const co = cacGiongViet();
      if (co.length) return xong(co);
      let het = false;
      const kt = () => { if (het) return; const ds = cacGiongViet(); if (ds.length) { het = true; xong(ds); } };
      speechSynthesis.addEventListener?.('voiceschanged', kt);
      setTimeout(() => { if (!het) { het = true; xong(cacGiongViet()); } }, choToiDa);
    });
  }
  let caiDat = { ten: '', toc: 1 };
  try { caiDat = { ...caiDat, ...JSON.parse(localStorage.getItem('giong-doc') || '{}') }; } catch (_) {}
  function chonGiong(ten, toc) {
    if (ten !== undefined) caiDat.ten = ten;
    if (toc !== undefined) caiDat.toc = Number(toc) || 1;
    try { localStorage.setItem('giong-doc', JSON.stringify(caiDat)); } catch (_) {}
  }

  // Chia thành câu ngắn: Chrome hay tự ngắt khi một lượt đọc dài quá ~15 giây
  function chiaCau(vanBan) {
    const cau = String(vanBan).replace(/\s+/g, ' ').trim().match(/[^.!?;:\n]+[.!?;:]*\s*/g) || [];
    const ra = [];
    cau.forEach(c => {
      c = c.trim(); if (!c) return;
      while (c.length > 180) { const k = c.lastIndexOf(',', 180) > 60 ? c.lastIndexOf(',', 180) + 1 : 180; ra.push(c.slice(0, k)); c = c.slice(k).trim(); }
      if (c) ra.push(c);
    });
    return ra;
  }

  let hangDoi = 0;          // số đoạn còn chờ đọc
  let luotDoc = 0;          // tăng mỗi lần đọc mới để bỏ các đoạn của lần cũ
  async function docTo(vanBan, { khiXong } = {}) {
    if (!('speechSynthesis' in window)) return false;
    speechSynthesis.cancel();
    const luot = ++luotDoc;
    const ds = await layGiongViet();
    const giong = ds.find(v => v.name === caiDat.ten) || ds[0] || null;
    const doan = chiaCau(vanBan);
    hangDoi = doan.length;
    doan.forEach((t, k) => {
      const u = new SpeechSynthesisUtterance(t);
      u.lang = giong ? giong.lang : 'vi-VN';
      if (giong) u.voice = giong;
      u.rate = caiDat.toc;
      u.onend = u.onerror = () => {
        if (luot !== luotDoc) return;
        hangDoi = Math.max(0, hangDoi - 1);
        if (k === doan.length - 1 && khiXong) khiXong();
      };
      speechSynthesis.speak(u);
    });
    return { coGiongViet: !!giong, giong: giong ? giong.name : '' };
  }
  const dangDoc = () => hangDoi > 0 || ('speechSynthesis' in window && speechSynthesis.speaking);
  const dungDoc = () => { luotDoc++; hangDoi = 0; if ('speechSynthesis' in window) speechSynthesis.cancel(); };

  // Đổi câu trả lời (Markdown + LaTeX) thành lời đọc được
  function docDuoc(vanBan) {
    const congThuc = (t) => {
      let s = t;
      for (let k = 0; k < 4; k++) {
        s = s.replace(/\\[dt]?frac\{([^{}]*)\}\{([^{}]*)\}/g, ' $1 phần $2 ')
             .replace(/\\sqrt\[3\]\{([^{}]*)\}/g, ' căn bậc ba của $1 ')
             .replace(/\\sqrt\{([^{}]*)\}/g, ' căn $1 ')
             .replace(/\\widehat\{([^{}]*)\}/g, ' góc $1 ')
             .replace(/\\(?:text|mathrm|mathbf|operatorname)\{([^{}]*)\}/g, ' $1 ');
      }
      return s.replace(/\^\{?2\}?/g, ' bình phương ').replace(/\^\{?3\}?/g, ' lập phương ')
        .replace(/\^\{?\\circ\}?/g, ' độ ').replace(/\^\{([^{}]*)\}|\^(\w)/g, ' mũ $1$2 ')
        .replace(/_\{?(\w+)\}?/g, ' $1 ')
        .replace(/\\(?:cdot|times)/g, ' nhân ').replace(/\\div|:/g, ' chia ')
        .replace(/\\le(?:q)?\b/g, ' nhỏ hơn hoặc bằng ').replace(/\\ge(?:q)?\b/g, ' lớn hơn hoặc bằng ')
        .replace(/\\ne(?:q)?\b/g, ' khác ').replace(/\\Rightarrow/g, ' suy ra ').replace(/\\Leftrightarrow/g, ' tương đương ')
        .replace(/\\pm/g, ' cộng trừ ').replace(/\\triangle/g, ' tam giác ').replace(/\\parallel/g, ' song song ')
        .replace(/\\perp/g, ' vuông góc ').replace(/\\in\b/g, ' thuộc ').replace(/\\pi/g, ' pi ').replace(/\\Delta/g, ' đen ta ')
        .replace(/\\infty/g, ' vô cùng ').replace(/\\%/g, ' phần trăm ').replace(/\{,\}/g, ' phẩy ')
        .replace(/=/g, ' bằng ').replace(/\+/g, ' cộng ').replace(/-/g, ' trừ ')
        .replace(/</g, ' nhỏ hơn ').replace(/>/g, ' lớn hơn ')
        .replace(/\\left|\\right|\\[a-zA-Z]+/g, ' ').replace(/[{}\\]/g, ' ');
    };
    return String(vanBan)
      .replace(/```[\s\S]*?```/g, ' ')
      .replace(/\$\$([\s\S]+?)\$\$/g, (_, t) => congThuc(t))
      .replace(/\$([^$]+)\$/g, (_, t) => congThuc(t))
      .replace(/[#*_`>|]/g, ' ')
      .replace(/\s+/g, ' ').trim();
  }

  return { hoTro, nghe, sangLatex, ganNut, doc: docTo, dungDoc, dangDoc, docDuoc, layGiongViet, chonGiong, caiDat: () => ({ ...caiDat }), chiaCau, _ganLoai: ganLoai };
})();
if (typeof module !== 'undefined') module.exports = GiongNoi;
