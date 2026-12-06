// =====================================================================
// HỌC TOÁN MỖI NGÀY · Khung "Vẽ hình (không bắt buộc)" cho từng câu
// Dùng ở trang Thi thử. Cần nạp js/ve-hinh.js trước.
//   const k = KhungVe.tao(phanTu, lenhMau);
//   k.layLenh()  -> lệnh vẽ của học sinh ('' nếu chưa vẽ thêm gì so với hình mẫu)
//   k.coLoi()    -> true nếu hình còn dòng lệnh lỗi
//   k.khoa(true) -> khóa không cho sửa
// =====================================================================
const KhungVe = (() => {
  const an = (s) => { const d = document.createElement('div'); d.textContent = s ?? ''; return d.innerHTML; };

  function tao(khung, lenhMau = '') {
    const mau = (lenhMau || '').trim();
    khung.innerHTML = `
      <details class="kv">
        <summary>📐 Vẽ hình (không bắt buộc)${mau ? ' <span class="kv-nhan">đã có sẵn hình của đề</span>' : ''}</summary>
        <p class="kv-goi-y">${mau
          ? 'Các lệnh bên dưới vẽ lại đúng hình của đề. Em thêm lệnh ở cuối để vẽ thêm (đường phụ, điểm mới, ký hiệu góc…).'
          : 'Mỗi dòng một lệnh, ví dụ: tamgiac ABC, duongcao AH BC, trungdiem M BC.'}</p>
        <div class="kv-luoi">
          <div>
            <textarea class="kv-lenh" spellcheck="false" placeholder="Mỗi dòng một lệnh"></textarea>
            <div class="kv-loi"></div>
            <div class="kv-nut">
              ${mau ? '<button type="button" class="kv-goc">↺ Về hình gốc của đề</button>' : ''}
              <button type="button" class="kv-mo-bang">📖 Bảng lệnh</button>
            </div>
          </div>
          <div class="kv-xem">Hình sẽ hiện ở đây</div>
        </div>
        <table class="kv-bang" hidden>${VeHinh.HUONG_DAN.map(([l, y]) => `<tr><td><code>${an(l)}</code></td><td>${an(y)}</td></tr>`).join('')}</table>
      </details>`;
    const o = khung.querySelector('.kv-lenh');
    const xem = khung.querySelector('.kv-xem');
    const loi = khung.querySelector('.kv-loi');
    let hen = null, kqCuoi = { svg: '', loi: [] };

    function veLai() {
      kqCuoi = VeHinh.ve(o.value);
      xem.innerHTML = kqCuoi.svg || 'Hình sẽ hiện ở đây';
      loi.textContent = kqCuoi.loi.join('\n');
      return kqCuoi;
    }
    o.value = mau ? mau + '\n' : '';
    veLai();
    o.addEventListener('input', () => { clearTimeout(hen); hen = setTimeout(veLai, 250); });
    khung.querySelector('.kv-goc')?.addEventListener('click', () => { o.value = mau + '\n'; veLai(); o.focus(); });
    khung.querySelector('.kv-mo-bang').addEventListener('click', () => {
      const b = khung.querySelector('.kv-bang'); b.hidden = !b.hidden;
    });

    return {
      layLenh: () => { const v = o.value.trim(); return v === mau ? '' : v; },
      coLoi: () => { const v = o.value.trim(); return !!v && v !== mau && veLai().loi.length > 0; },
      khoa: (k) => { o.readOnly = k; khung.querySelectorAll('button').forEach(b => { b.disabled = k; }); }
    };
  }

  return { tao };
})();
