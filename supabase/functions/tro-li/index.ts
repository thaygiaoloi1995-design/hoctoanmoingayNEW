// @ts-nocheck
// =====================================================================
// HỌC TOÁN MỖI NGÀY · Trợ lí AI cho giáo viên (Supabase Edge Function "tro-li")
// Cách cài: Supabase > Edge Functions > Deploy a new function > Via Editor,
//           đặt tên tro-li, xóa code mẫu, dán TOÀN BỘ file này, bấm Deploy.
//           Sau đó vào Settings của hàm, TẮT "Verify JWT" (hàm tự kiểm tra đăng nhập).
//
// Dùng chung Secret ANTHROPIC_API_KEY với hàm cham-bai. Tùy chọn thêm:
//   MO_HINH_TRO_LI   mô hình dùng cho trợ lí (mặc định claude-sonnet-5-5)
//   GIOI_HAN_TRO_LI  số câu hỏi mỗi giáo viên mỗi ngày (mặc định 40)
//   SO_TOKEN_TOI_DA  độ dài tối đa của câu trả lời, gồm cả phần AI suy nghĩ (mặc định 16000)
// Trình duyệt gọi: db.functions.invoke('tro-li', { body: { che_do, tin_nhan } })
//   tin_nhan = [{ vai: 'gv' | 'ai', noi_dung: '...', anh: { loai: 'image/jpeg', du_lieu: '<base64>' } }]
// =====================================================================

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS'
};
const traVe = (ma, duLieu) => new Response(JSON.stringify(duLieu), {
  status: ma, headers: { ...CORS, 'Content-Type': 'application/json; charset=utf-8' }
});
const bien = (ten, macDinh) => (Deno.env.get(ten) ?? macDinh);

function taoSupabase() {
  const url = bien('SUPABASE_URL');
  let khoa = bien('SUPABASE_SERVICE_ROLE_KEY');
  try {
    const moi = JSON.parse(bien('SUPABASE_SECRET_KEYS', '{}'));
    if (moi && moi.default) khoa = moi.default;
  } catch (_) { /* dùng khóa cũ */ }
  if (!url || !khoa) throw new Error('Không đọc được khóa máy chủ của Supabase');
  const dau = khoa.startsWith('sb_')
    ? { apikey: khoa, 'Content-Type': 'application/json' }
    : { apikey: khoa, Authorization: `Bearer ${khoa}`, 'Content-Type': 'application/json' };
  return {
    async nguoiDung(phien) {
      const r = await fetch(`${url}/auth/v1/user`, { headers: { apikey: khoa, Authorization: `Bearer ${phien}` } });
      return r.ok ? r.json() : null;
    },
    async doc(duongDan, demSo = false) {
      const h = demSo ? { ...dau, Prefer: 'count=exact', Range: '0-0' } : dau;
      const r = await fetch(`${url}/rest/v1/${duongDan}`, { headers: h });
      if (!r.ok) throw new Error(`Đọc dữ liệu lỗi (${r.status}): ${await r.text()}`);
      if (demSo) return Number((r.headers.get('content-range') || '*/0').split('/')[1]) || 0;
      return r.json();
    },
    async them(bang, duLieu) {
      const r = await fetch(`${url}/rest/v1/${bang}`, {
        method: 'POST', headers: { ...dau, Prefer: 'return=minimal' }, body: JSON.stringify(duLieu)
      });
      if (!r.ok) throw new Error(`Ghi dữ liệu lỗi (${r.status}): ${await r.text()}`);
    }
  };
}

function dauNgayVN() {
  const vn = new Date(Date.now() + 7 * 3600 * 1000);
  return vn.toISOString().slice(0, 10) + 'T00:00:00+07:00';
}

// ---------------- Lời dặn cho AI theo từng chế độ ----------------
const CHUNG = `Bạn là trợ lí của một giáo viên toán THCS/THPT ở Việt Nam, dạy theo chương trình GDPT 2018 (sách Kết nối tri thức, Chân trời sáng tạo, Cánh diều).
Quy tắc trình bày:
- Trả lời bằng tiếng Việt, xưng "tôi", gọi người dùng là "thầy/cô".
- Mọi công thức viết bằng LaTeX: trong dòng dùng $...$, công thức riêng một dòng dùng $$...$$. Không dùng \\( \\) hay \\[ \\].
- Dùng Markdown đơn giản: tiêu đề ###, **in đậm**, danh sách "- " hoặc "1. ". Không dùng bảng HTML.
- Viết ngắn gọn, đúng kí hiệu sách giáo khoa Việt Nam (dùng dấu phẩy thập phân, \\widehat{ABC} cho góc, \\triangle cho tam giác).
- Nếu ảnh mờ hoặc đề không rõ, nói rõ chỗ chưa đọc được và đoán hợp lý nhất, ghi chú lại.
- Khi cần hình vẽ, có thể kèm khối lệnh vẽ của trang web (mỗi dòng một lệnh, tiếng Việt không dấu) đặt trong \`\`\`vehinh ... \`\`\`. Các lệnh có sẵn: diem A(x;y), doan AB, doan AB=5cm, netdut AB, duongthang AB, tia AB, tamgiac ABC, tamgiac ABC vuong A, tamgiac ABC can A, tamgiac ABC deu, tamgiac ABC AB=5 AC=4 A=60, hinhvuong ABCD, hinhchunhat ABCD, hinhbinhhanh ABCD, hinhthoi ABCD, hinhthang ABCD, tugiac ABCD, trungdiem M AB, duongcao AH BC, trungtuyen AM BC, phangiac AD BC, giao I AB CD, duongtron O 3, duongtron O A, duongtron ngoaitiep ABC, duongtron noitiep ABC, goc ABC, gocvuong ABC, bang AB AC, sodo AB, mau do|xanh|cam|den, truc, dothi y=x^2.`;

const CHE_DO = {
  giai: `${CHUNG}
Nhiệm vụ: GIẢI BÀI TẬP thầy/cô gửi (gõ chữ hoặc chụp ảnh).
- Chép lại đề bài ngắn gọn (mục "### Đề bài").
- Lời giải chi tiết từng bước như đáp án chấm của giáo viên ("### Lời giải"), có lập luận đầy đủ, điều kiện xác định nếu cần.
- Kết luận rõ ràng. Nếu có nhiều ý a), b), c) thì giải lần lượt.
- Cuối cùng thêm "### Lưu ý khi dạy": 1–3 lỗi học sinh hay mắc với bài này.`,
  che_de: `${CHUNG}
Nhiệm vụ: CHẾ BÀI TOÁN MỚI theo yêu cầu của thầy/cô (có thể dựa trên ảnh một bài mẫu).
- Giữ đúng dạng, mức độ và kiến thức của bài mẫu (nếu có), đổi số liệu/bối cảnh hợp lí, đảm bảo đáp số đẹp.
- Nếu thầy/cô không nói số lượng, chế 3 bài, tăng dần độ khó (Nhận biết → Thông hiểu → Vận dụng).
- Với mỗi bài: "### Bài n", đề bài, rồi "**Đáp án:**" và lời giải ngắn gọn. Tự kiểm tra lại đáp án trước khi trả lời.
- Nếu được yêu cầu trắc nghiệm: ghi các lựa chọn A, B, C, D trên các dòng riêng và nêu đáp án đúng. Đúng/sai: 4 ý a) b) c) d) và đáp án Đ/S từng ý. Trả lời ngắn: đáp số là một số.`,
  hoi_dap: `${CHUNG}
Nhiệm vụ: TRẢ LỜI CÂU HỎI của thầy/cô về dạy học toán: kiến thức, phương pháp, soạn bài, ra đề, chấm bài, xây dựng ma trận đề, nhận xét học sinh...
Trả lời thẳng vào câu hỏi, có ví dụ cụ thể khi cần.`,
  giong_noi: `${CHUNG}
Nhiệm vụ: thầy/cô đang NÓI CHUYỆN bằng giọng nói với trợ lí. Câu hỏi được chuyển từ giọng nói thành chữ nên có thể sai chính tả, hãy hiểu theo ý gần nhất.
Trả lời ngắn gọn (tối đa khoảng 120 từ), câu văn tự nhiên để đọc thành tiếng. Hạn chế công thức dài; nếu cần công thức thì vẫn viết bằng $...$.`
};

// ---------------- Gọi Claude ----------------
async function hoiClaude(heThong, cacTin) {
  const r = await fetch('https://api.anthropic.com/v1/messages', {
    method: 'POST',
    headers: {
      'x-api-key': bien('ANTHROPIC_API_KEY'),
      'anthropic-version': '2023-06-01',
      'content-type': 'application/json'
    },
    body: JSON.stringify({
      model: bien('MO_HINH_TRO_LI', 'claude-sonnet-5-5'),
      // Các mô hình mới (Sonnet 5.x...) tự "suy nghĩ" trước khi trả lời và phần suy nghĩ
      // cũng tính vào max_tokens. Đặt rộng để còn chỗ cho câu trả lời (chỉ tính tiền phần dùng thật).
      max_tokens: Number(bien('SO_TOKEN_TOI_DA', '16000')) || 16000,
      system: heThong,
      messages: cacTin
    })
  });
  if (!r.ok) throw new Error(`Claude API lỗi ${r.status}: ${(await r.text()).slice(0, 300)}`);
  const kq = await r.json();
  const chu = (kq.content || []).filter(c => c.type === 'text').map(c => c.text).join('').trim();
  if (!chu) {
    console.error('Claude trả về không có chữ:', kq.stop_reason, JSON.stringify(kq.content || []).slice(0, 300));
    throw new Error(kq.stop_reason === 'max_tokens'
      ? 'Trợ lí suy nghĩ quá lâu nên chưa kịp trả lời. Thầy/cô hỏi ngắn gọn hơn hoặc tăng Secret SO_TOKEN_TOI_DA.'
      : `Trợ lí không trả lời (lí do: ${kq.stop_reason || 'không rõ'}). Thầy/cô thử hỏi lại.`);
  }
  return {
    chu,
    vao: kq.usage?.input_tokens ?? null,
    ra: kq.usage?.output_tokens ?? null
  };
}

// Đổi lịch sử trò chuyện của trang web thành tin nhắn cho Claude.
// Chỉ giữ ảnh ở tin nhắn cuối để tiết kiệm (ảnh cũ thay bằng một dòng ghi chú).
const LOAI_ANH = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
function dungTinNhan(tinNhan) {
  const ds = (Array.isArray(tinNhan) ? tinNhan : []).slice(-12);
  const ra = [];
  ds.forEach((t, k) => {
    const vai = t && t.vai === 'ai' ? 'assistant' : 'user';
    const chu = String(t?.noi_dung || '').slice(0, 8000);
    const laCuoi = k === ds.length - 1;
    const noiDung = [];
    if (vai === 'user' && t.anh && t.anh.du_lieu) {
      if (laCuoi && LOAI_ANH.includes(t.anh.loai) && t.anh.du_lieu.length < 7_000_000) {
        noiDung.push({ type: 'image', source: { type: 'base64', media_type: t.anh.loai, data: t.anh.du_lieu } });
      } else {
        noiDung.push({ type: 'text', text: '[Thầy/cô đã gửi một ảnh ở tin nhắn này]' });
      }
    }
    if (chu) noiDung.push({ type: 'text', text: chu });
    if (!noiDung.length) return;
    // Claude cần các lượt xen kẽ người dùng / trợ lí: gộp các tin liền nhau cùng vai
    const truoc = ra[ra.length - 1];
    if (truoc && truoc.role === vai) truoc.content.push(...noiDung);
    else ra.push({ role: vai, content: noiDung });
  });
  while (ra.length && ra[0].role !== 'user') ra.shift();
  return ra;
}

// ---------------- Xử lý yêu cầu ----------------
Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response(null, { status: 204, headers: CORS });
  if (req.method !== 'POST') return traVe(405, { loi: 'Chỉ nhận POST' });

  try {
    const sb = taoSupabase();
    const phien = (req.headers.get('authorization') || '').replace(/^Bearer\s+/i, '');
    const nd = phien ? await sb.nguoiDung(phien) : null;
    if (!nd || !nd.id) return traVe(401, { loi: 'Thầy/cô cần đăng nhập để dùng trợ lí.' });

    const hoSo = await sb.doc(`profiles?id=eq.${nd.id}&select=vai_tro`);
    if (!hoSo.length || hoSo[0].vai_tro !== 'giao_vien') {
      return traVe(403, { loi: 'Trợ lí AI chỉ dành cho tài khoản giáo viên.' });
    }

    const gioiHan = Number(bien('GIOI_HAN_TRO_LI', '40')) || 40;
    const daDung = await sb.doc(
      `tro_li_nhat_ky?user_id=eq.${nd.id}&created_at=gte.${encodeURIComponent(dauNgayVN())}&select=id`, true);
    if (daDung >= gioiHan) {
      return traVe(429, { loi: `Hôm nay thầy/cô đã dùng hết ${gioiHan} lượt hỏi trợ lí. Mai dùng tiếp nhé.`, con_lai: 0 });
    }

    let body;
    try { body = await req.json(); } catch (_) { return traVe(400, { loi: 'Dữ liệu gửi lên không đúng.' }); }
    const cheDo = CHE_DO[body?.che_do] ? body.che_do : 'hoi_dap';
    const cacTin = dungTinNhan(body?.tin_nhan);
    if (!cacTin.length) return traVe(400, { loi: 'Thầy/cô chưa nhập câu hỏi.' });
    if (!bien('ANTHROPIC_API_KEY')) return traVe(500, { loi: 'Chưa cài Secret ANTHROPIC_API_KEY.' });

    const kq = await hoiClaude(CHE_DO[cheDo], cacTin);

    const tinCuoi = (Array.isArray(body.tin_nhan) ? body.tin_nhan : []).slice(-1)[0] || {};
    try {
      await sb.them('tro_li_nhat_ky', {
        user_id: nd.id, che_do: cheDo, co_anh: !!(tinCuoi.anh && tinCuoi.anh.du_lieu),
        cau_hoi: String(tinCuoi.noi_dung || '').slice(0, 300), so_token_vao: kq.vao, so_token_ra: kq.ra
      });
    } catch (e) { console.error('Không ghi được nhật ký:', e.message); }

    return traVe(200, { tra_loi: kq.chu, con_lai: Math.max(0, gioiHan - daDung - 1) });
  } catch (e) {
    console.error(e);
    return traVe(500, { loi: 'Trợ lí đang gặp lỗi: ' + String(e.message || e).slice(0, 300) });
  }
});
