// =====================================================================
// HỌC TOÁN MỖI NGÀY · Thông tin nhận chuyển khoản (Giai đoạn 7)
// Đây là thông tin CÔNG KHAI để học sinh chuyển tiền, giống như in trên tờ rơi.
// Chỉ điền số tài khoản NHẬN tiền và tên chủ tài khoản. TUYỆT ĐỐI KHÔNG điền
// mật khẩu, mã OTP, số thẻ hay mã CVV vào đây.
//
// NGAN_HANG: mã ngân hàng theo VietQR, ví dụ:
//   ICB = VietinBank · VCB = Vietcombank · BIDV = BIDV · VBA = Agribank
//   MB = MB Bank · TCB = Techcombank · ACB = ACB · TPB = TPBank · VPB = VPBank
// =====================================================================
const THANH_TOAN = {
  NGAN_HANG: 'ICB',                       // mã ngân hàng (xem danh sách trên)
  TEN_NGAN_HANG: 'VietinBank',            // tên hiển thị cho học sinh
  SO_TAI_KHOAN: '106872154053',              // <-- SỬA: số tài khoản nhận tiền
  TEN_TAI_KHOAN: 'DANG THANG LOI',             // <-- SỬA: tên chủ tài khoản, VIẾT HOA KHÔNG DẤU
  THOI_GIAN_KICH_HOAT: 'trong vòng 12 giờ (thường nhanh hơn)',
  LIEN_HE: 'Zalo: (0986732092)', // <-- SỬA: nơi học sinh hỏi khi chưa được kích hoạt
  // Số lượt chấm từng bước bằng AI mỗi ngày: nên khớp với Secrets GIOI_HAN_MIEN_PHI và GIOI_HAN_TRA_PHI
  LUOT_MIEN_PHI: 5,
  LUOT_TRA_PHI: 50
};
