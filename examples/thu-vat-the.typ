#import "../baigiang.typ": *
#set page(width: 24cm, height: auto, margin: 0.6cm)
#set text(size: 10pt)
#bang-vat-the(cot: 11)
#line(length: 100%)
#bang-vat-the(cot: 11, kieu: "net")
#line(length: 100%)
// tự dò khung, quay, lật, dời, bề ngang, neo
#let o(b) = box(stroke: 0.3pt + gray, inset: 2pt, b)
#grid(columns: 5, gutter: 8pt, align: bottom,
  o(hinh(w: 4cm, khung: true, ctx => { let A = (0, 0); let B = (40, 0); let D = (40, 30); doan(A, B); vat-the("cay", B, D); vat-the("nguoi", A, rong: 0.4cm); doan(A, D, dut: true) })),
  o(hinh(w: 4cm, khung: true, ctx => { let A = (0, 0); let B = (3, 2); doan(A, B); vat-the("may-bay", B, goc: 33.7); vat-the("drone", A, lat: true); vat-the("nui", (1.5, -1), rong: 3) })),
  o(hinh(w: 4cm, khung: true, ctx => { let A = (0, 0); let M = (0, 1.6); let D = (4, 6); vat-the("nguoi-gio-tay", A, M); let T = diem-vat("nguoi-gio-tay", A, M, "tay"); doan(T, D); vat-the("dieu", D, goc: -45deg); diem(T); doan(A, (4, 0)) })),
  o(hinh(w: 4cm, khung: true, ctx => { let A = (0, 0); let B = (1, 5); vat-the("toa-nha", A, B, ngang: 0.8cm, xien: true, lat: true); vat-the("tuong-gach", (3, 0), (3, 4), ngang: 1); vat-the("thang", (1.6, 0), (3, 4)); doan((-1, 0), (4, 0)) })),
  o(hinh(w: 4cm, khung: true, ctx => { vat-the(ctx-quay(ctx, 20deg), "o-to", (2, 1), rong: 1.4cm); vat-the(ctx, "dong-ho", (0, 0), gio: (3, 0)); vat-the("nhiet-ke", (3, 0), cao: 2cm, muc: 0.9); vat-the("xuc-xac", (1, -1), so: 1, dy: 2mm); vat-the("coc", (2, -1), cao: 1cm) })),
)
// trong câu hỏi, hình tự bọc chữ
#voi-hinh([Một ngọn hải đăng #lorem(30)], hinh(w: 3cm, ctx => { let C = (0, 0); let D = (0, 5); vat-the("hai-dang", C, D); vat-the("tau", (6, 0)); doan((6, 0), D) }))
