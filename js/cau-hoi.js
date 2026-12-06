// =====================================================================
// HỌC TOÁN MỖI NGÀY · Câu hỏi khách quan dùng chung
//   trac_nghiem  : chọn 1 trong 4 đáp án A, B, C, D
//   dung_sai     : 1 đến 4 ý (a, b, c, d), mỗi ý chọn Đúng hoặc Sai
//   tra_loi_ngan : điền một đáp số
// Cách dùng:
//   if (CauHoi.laKhachQuan(de)) {
//     const o = CauHoi.ve(khung, de);      // vẽ phần chọn đáp án
//     o.layTraLoi()                        // "B" | "DSDS" | "2.5" | null nếu chưa làm xong
//     CauHoi.ketQuaHTML(de, bai)           // HTML kết quả sau khi chấm
//   }
// Cần KaTeX (renderMathInElement) để hiện công thức trong lựa chọn.
// =====================================================================
const CauHoi = (() => {
  const CHU = ['A', 'B', 'C', 'D'], Y = ['a', 'b', 'c', 'd'];
  const TEN_DANG = { tu_luan: 'Tự luận', trac_nghiem: 'Trắc nghiệm', dung_sai: 'Đúng/Sai', tra_loi_ngan: 'Trả lời ngắn' };
  let dem = 0;

  // Chèn kiểu dáng một lần cho mọi trang
  if (!document.getElementById('kieu-cau-hoi')) {
    const st = document.createElement('style');
    st.id = 'kieu-cau-hoi';
    st.textContent = `
      .ch-lua-chon { display: grid; gap: 10px; margin-top: 12px; }
      .ch-lc { display: flex; gap: 12px; align-items: center; padding: 12px 14px; border: 2px solid #F5D9C6; border-radius: 14px; background: #fff; cursor: pointer; transition: border-color .15s, background .15s; }
      .ch-lc:hover { border-color: #FF7A1A; }
      .ch-lc input { position: absolute; opacity: 0; pointer-events: none; }
      .ch-lc .ch-chu { flex: none; width: 34px; height: 34px; border-radius: 50%; display: grid; place-items: center; font-weight: 800; background: #FFF6EE; color: #E25E00; }
      .ch-lc.chon { border-color: #FF7A1A; background: #FFF6EE; }
      .ch-lc.chon .ch-chu { background: #FF7A1A; color: #fff; }
      .ch-lc.khoa { cursor: default; }
      .ch-ds { width: 100%; border-collapse: collapse; margin-top: 12px; }
      .ch-ds td { padding: 10px 8px; border-bottom: 1px solid #FFE3CC; vertical-align: middle; }
      .ch-ds td.ch-y { width: 30px; font-weight: 800; color: #E25E00; }
      .ch-ds .ch-nut { display: inline-flex; gap: 6px; }
      .ch-ds button { min-width: 64px; padding: 7px 10px; border-radius: 99px; border: 2px solid #F5D9C6; background: #fff; font: inherit; font-weight: 700; color: #7A6358; cursor: pointer; }
      .ch-ds button.chon-d { background: #16C79A; border-color: #16C79A; color: #fff; }
      .ch-ds button.chon-s { background: #FF4F81; border-color: #FF4F81; color: #fff; }
      .ch-ngan { display: flex; gap: 10px; align-items: center; margin-top: 12px; flex-wrap: wrap; }
      .ch-ngan input { max-width: 220px; font-size: 1.2rem; font-weight: 700; padding: 10px 14px; border-radius: 12px; border: 2px solid #F5D9C6; }
      .ch-ngan input:focus { outline: none; border-color: #FF7A1A; }
      .ch-kq .ch-lc.dung { border-color: #16C79A; background: #E7FAF3; }
      .ch-kq .ch-lc.dung .ch-chu { background: #16C79A; color: #fff; }
      .ch-kq .ch-lc.sai { border-color: #FF4F81; background: #FFF0F4; }
      .ch-kq .ch-lc.sai .ch-chu { background: #FF4F81; color: #fff; }
      .ch-kq .ch-dau { margin-left: auto; font-weight: 800; }
      .ch-kq tr.dung td { background: #E7FAF3; } .ch-kq tr.sai td { background: #FFF0F4; }
      .ch-the { display: inline-block; padding: 2px 10px; border-radius: 99px; font-size: .8rem; font-weight: 700; }
      .ch-the.d { background: #E3FAF3; color: #0B7A5E; } .ch-the.s { background: #FFE4EC; color: #C21E56; }
      .ch-loi-giai { margin-top: 10px; padding: 10px 12px; border-radius: 10px; background: #FFF7E1; font-size: .92rem; }`;
    document.head.appendChild(st);
  }

  function anToan(chu) { const d = document.createElement('div'); d.textContent = chu ?? ''; return d.innerHTML; }
  function veCT(phanTu) {
    if (typeof renderMathInElement !== 'function') return;
    renderMathInElement(phanTu, { delimiters: [{ left: '$$', right: '$$', display: true }, { left: '$', right: '$', display: false }], throwOnError: false });
  }
  const laKhachQuan = (de) => !!de && !!de.loai && de.loai !== 'tu_luan';
  const soDep = (s) => String(s ?? '').replace('.', ',');
  const chuDS = (c) => (c === 'D' ? 'Đúng' : c === 'S' ? 'Sai' : '—');

  // ---------- Vẽ phần làm bài ----------
  function ve(khung, de) {
    const ma = 'ch' + (++dem);
    const lc = Array.isArray(de.lua_chon) && de.lua_chon.length ? de.lua_chon : ['', '', '', ''];
    let traLoi = null;          // giá trị hiện tại

    if (de.loai === 'trac_nghiem') {
      khung.innerHTML = `<div class="ch-lua-chon">${lc.map((x, i) => `
        <label class="ch-lc"><input type="radio" name="${ma}" value="${CHU[i]}"><span class="ch-chu">${CHU[i]}</span><span class="ch-nd">${anToan(x)}</span></label>`).join('')}</div>`;
      khung.querySelectorAll('input').forEach(o => o.addEventListener('change', () => {
        traLoi = o.value;
        khung.querySelectorAll('.ch-lc').forEach(l => l.classList.toggle('chon', l.querySelector('input').checked));
      }));
    } else if (de.loai === 'dung_sai') {
      const chon = lc.map(() => '');
      khung.innerHTML = `<table class="ch-ds">${lc.map((x, i) => `
        <tr><td class="ch-y">${lc.length > 1 ? Y[i] + ')' : '•'}</td><td class="ch-nd">${anToan(x)}</td>
          <td style="text-align:right"><span class="ch-nut"><button type="button" data-i="${i}" data-v="D">Đúng</button><button type="button" data-i="${i}" data-v="S">Sai</button></span></td></tr>`).join('')}</table>`;
      khung.querySelectorAll('button').forEach(b => b.addEventListener('click', () => {
        const i = Number(b.dataset.i);
        chon[i] = b.dataset.v;
        khung.querySelectorAll(`button[data-i="${i}"]`).forEach(x => x.classList.remove('chon-d', 'chon-s'));
        b.classList.add(b.dataset.v === 'D' ? 'chon-d' : 'chon-s');
        traLoi = chon.every(Boolean) ? chon.join('') : null;
      }));
      khung._chonDS = chon;
    } else {
      khung.innerHTML = `<div class="ch-ngan"><label for="${ma}" style="margin:0">Đáp số:</label>
        <input id="${ma}" inputmode="decimal" autocomplete="off" placeholder="Ví dụ: 2,5">
        <span class="hint" style="font-size:.85rem;color:#7A6358">Dùng dấu phẩy cho số thập phân, ví dụ -1,25</span></div>`;
      const o = khung.querySelector('input');
      o.addEventListener('input', () => { traLoi = o.value.trim() || null; });
    }
    veCT(khung);

    return {
      layTraLoi: () => (de.loai === 'tra_loi_ngan' && traLoi ? traLoi.replace(/\s/g, '') : traLoi),
      // Đúng/sai: số ý đã chọn (để báo "còn thiếu ý")
      soYDaChon: () => (khung._chonDS ? khung._chonDS.filter(Boolean).length : null),
      soY: () => lc.length,
      khoa: (k) => khung.querySelectorAll('input, button').forEach(x => { x.disabled = k; })
    };
  }

  // ---------- Hiện kết quả sau khi chấm ----------
  function ketQuaHTML(de, bai) {
    const nx = bai.nhan_xet || {};
    const traLoi = String((bai.cac_buoc || [])[0] ?? '');
    const dung = nx.dap_an_dung;
    const lc = Array.isArray(de.lua_chon) ? de.lua_chon : [];
    let than = '';
    if (de.loai === 'trac_nghiem') {
      than = `<div class="ch-lua-chon">${lc.map((x, i) => {
        const c = CHU[i], laDung = dung && c === dung, emChon = c === traLoi.toUpperCase();
        const lop = laDung ? 'dung' : emChon ? 'sai' : '';
        return `<div class="ch-lc khoa ${lop}"><span class="ch-chu">${c}</span><span class="ch-nd">${anToan(x)}</span>
          <span class="ch-dau">${emChon ? (laDung ? '✓ Em chọn' : '✗ Em chọn') : laDung ? '✓ Đáp án' : ''}</span></div>`;
      }).join('')}</div>`;
    } else if (de.loai === 'dung_sai') {
      than = `<table class="ch-ds">${lc.map((x, i) => {
        const em = traLoi[i], da = dung ? dung[i] : null, ok = nx.chi_tiet ? nx.chi_tiet[i] : null;
        return `<tr class="${ok === true ? 'dung' : ok === false ? 'sai' : ''}"><td class="ch-y">${lc.length > 1 ? Y[i] + ')' : '•'}</td><td class="ch-nd">${anToan(x)}</td>
          <td style="white-space:nowrap;text-align:right">Em: <span class="ch-the ${em === 'D' ? 'd' : 's'}">${chuDS(em)}</span>
          ${da ? ` · Đáp án: <span class="ch-the ${da === 'D' ? 'd' : 's'}">${chuDS(da)}</span>` : ''} ${ok === true ? '✓' : ok === false ? '✗' : ''}</td></tr>`;
      }).join('')}</table>`;
    } else {
      const ok = nx.diem === 10;
      than = `<div class="ch-ngan">Em trả lời: <b style="font-size:1.15rem">${anToan(soDep(traLoi)) || '—'}</b> ${nx.diem != null ? (ok ? '✓' : '✗') : ''}
        ${dung && !ok ? ` · Đáp số đúng: <b style="color:#0B7A5E">${anToan(soDep(dung))}</b>` : ''}</div>`;
    }
    const loiGiai = nx.loi_giai ? `<div class="ch-loi-giai ch-ct">📘 <b>Lời giải:</b> ${anToan(nx.loi_giai)}</div>` : '';
    return `<div class="ch-kq ch-ct">${than}</div>${loiGiai}`;
  }

  // Sau khi gắn ketQuaHTML vào trang, gọi hàm này để vẽ công thức
  function veCongThucKetQua(phanTu) { phanTu.querySelectorAll('.ch-ct').forEach(veCT); }

  return { laKhachQuan, ve, ketQuaHTML, veCongThucKetQua, TEN_DANG };
})();
