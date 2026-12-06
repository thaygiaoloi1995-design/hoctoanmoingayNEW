// =====================================================================
// HỌC TOÁN MỖI NGÀY · Chuyển nhanh giữa VIẾT CHỮ và GÕ CÔNG THỨC
// trong ô lời giải (MathLive). Dùng chung cho Bài hôm nay và Thi thử.
//
//   const nut = GoChu.taoNut();          // nút "Công thức / Chữ" đặt cạnh ô
//   GoChu.gan(oMathField, nut);
//
// Cách chuyển chế độ:
//   • Bấm nút bên trái ô
//   • Nhấn phím  $  (giống cách giáo viên viết công thức trong đề)
//   • Đang gõ công thức, nhấn  Space  2 lần liền  -> sang viết chữ
//   • Đang gõ công thức mà gõ chữ có dấu (ă, â, ê, ô, ơ, ư, đ, á, ...) -> tự sang viết chữ
// =====================================================================
const GoChu = (() => {
  const CO_DAU = /[àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ]/i;

  function cheDo(o) {
    try { return o.mode === 'text' ? 'text' : (o.mode === 'latex' ? 'latex' : 'math'); }
    catch (e) { return 'math'; }
  }

  function chuyen(o, moi) {
    try { o.executeCommand(['switchMode', moi]); return; } catch (e) { /* thử cách khác */ }
    try { o.mode = moi; } catch (e) { /* bản MathLive quá cũ */ }
  }

  function taoNut() {
    const nut = document.createElement('button');
    nut.type = 'button';
    nut.className = 'nut-che-do';
    nut.innerHTML = '<b>𝑥²</b><span>Công thức</span>';
    return nut;
  }

  function gan(o, nut) {
    const capNhat = () => {
      const laChu = cheDo(o) === 'text';
      nut.classList.toggle('dang-chu', laChu);
      nut.innerHTML = laChu ? '<b>Aa</b><span>Chữ</span>' : '<b>𝑥²</b><span>Công thức</span>';
      nut.title = laChu
        ? 'Đang viết chữ. Bấm (hoặc nhấn phím $) để gõ công thức'
        : 'Đang gõ công thức. Bấm (hoặc nhấn phím $, hay Space 2 lần) để viết chữ';
      o.classList.toggle('dang-viet-chu', laChu);
    };
    const doi = (moi) => { chuyen(o, moi); capNhat(); };

    // Giữ con trỏ trong ô khi bấm nút
    nut.addEventListener('mousedown', (e) => e.preventDefault());
    nut.addEventListener('click', () => {
      o.focus();
      doi(cheDo(o) === 'text' ? 'math' : 'text');
    });

    ['mode-change', 'selection-change', 'focus', 'focusin'].forEach(ten =>
      o.addEventListener(ten, () => setTimeout(capNhat, 0)));

    // Phím tắt: $ đổi chế độ; Space 2 lần (đang ở công thức) sang chữ
    let lanSpace = 0;
    o.addEventListener('keydown', (e) => {
      if (e.ctrlKey || e.metaKey || e.altKey) return;
      const m = cheDo(o);
      if (m === 'latex') return;          // đang gõ lệnh LaTeX (sau dấu \) thì để nguyên
      if (e.key === '$') {
        e.preventDefault(); e.stopPropagation();
        doi(m === 'text' ? 'math' : 'text');
        return;
      }
      if (e.key === ' ' && m === 'math') {
        const bay = Date.now();
        if (bay - lanSpace < 600) {
          e.preventDefault(); e.stopPropagation();
          lanSpace = 0;
          doi('text');
          // thêm một dấu cách để chữ không dính vào công thức phía trước
          if (o.value) { try { o.insert(' ', { mode: 'text' }); } catch (_) {} }
          return;
        }
        lanSpace = bay;
        return;
      }
      lanSpace = 0;
    }, { capture: true });

    // Gõ chữ tiếng Việt có dấu khi đang ở công thức -> tự chuyển sang viết chữ
    o.addEventListener('beforeinput', (e) => {
      const d = e.data;
      if (!d || cheDo(o) !== 'math' || !CO_DAU.test(d)) return;
      e.preventDefault();
      doi('text');
      try { o.insert(d, { mode: 'text' }); } catch (_) { try { o.insert(d); } catch (__) {} }
      capNhat();
    }, { capture: true });

    capNhat();
  }

  return { gan, taoNut, cheDo };
})();
