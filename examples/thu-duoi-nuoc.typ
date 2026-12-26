// File thử nhóm hình DƯỚI NƯỚC của `vat-the`: cá, sen, bèo, ếch, sông, ao.
#import "../baigiang.typ": *
#set page(width: 21cm, height: auto, margin: 1cm)
#set text(size: 10pt)
#let ten = ("ca", "ca-chep", "ca-koi", "ca-vang", "dan-ca", "tom", "cua", "rua", "ech", "ech-la-sen", "la-sen", "la-sen-cao", "bup-sen", "hoa-sen", "khom-sen", "bui-beo", "beo-tay", "rong")
#bang-vat-the(cot: 9, ten: ten)
#line(length: 100%)
#bang-vat-the(cot: 9, ten: ten, kieu: "net")
#line(length: 100%)
#align(center, hinh(w: 9cm, ctx => vat-the("ao-sen", (0, 0), rong: 8cm)))

// Ao cá hình tứ giác: AB = 12, BC = 13, CD = 8, DA = 13, góc ABC = 74°. Chỉ gõ A, B; C, D dựng từ số đo.
#voi-hinh([*Ao cá.* Ao cá hình tứ giác $A B C D$ có $A B = 12$ m, $B C = 13$ m, $C D = 8$ m, $D A = 13$ m và $hat(A B C) = 74 degree$. Tính diện tích ao cá (làm tròn kết quả đến hàng phần mười).],
  hinh(w: 6.5cm, ctx => {
    let (A, B) = ((0, 0), (12, 0))
    let C = toa-cuc(B, 13, 180deg - 74deg)
    let D = giao-hai-duong-tron(A, 13, C, 8).sorted(key: P => P.at(1)).last()
    da-giac((A, B, C, D), mau: rgb(120, 78, 40), day: 2pt, to: rgb(170, 216, 240))
    let G = chia(A, C, 0.5)
    vat-the("ca-koi", chia(D, B, 0.32), rong: 1cm, goc: 200deg)
    vat-the("ca-koi", chia(G, C, 0.12), rong: 1cm, goc: 35deg, mau: orange)
    vat-the("ca-vang", chia(A, B, 0.42), rong: 0.8cm, dy: 0.7cm)
    vat-the("ech-la-sen", chia(A, D, 0.42), rong: 0.9cm, dx: 0.75cm)
    vat-the("la-sen", C, rong: 0.8cm, dx: -0.55cm, dy: -0.75cm)
    vat-the("la-sen", A, rong: 0.8cm, dx: 0.7cm, dy: 0.45cm, lat: true)
    vat-the("bup-sen", A, cao: 0.9cm, dx: 0.95cm, dy: 0.5cm, goc: -8deg)
    vat-the("bui-beo", chia(B, C, 0.45), rong: 0.8cm, dx: -0.75cm)
    goc(B, A, C, r: 1.6, ten: $74 degree$, mau: blue)
    for (P, Q, so, phia) in ((A, B, $12$, "below"), (B, C, $13$, "right"), (C, D, $8$, "above"), (D, A, $13$, "left")) { doan(P, Q, mau: rgb(120, 78, 40), day: 2pt, ten: so, huong: phia) }
    diem(A, ten: $A$, huong: "below-left"); diem(B, ten: $B$, huong: "below-right"); diem(C, ten: $C$, huong: "above-right"); diem(D, ten: $D$, huong: "above-left")
  }))

// Bề rộng sông: sông nhiều cỡ, có và không có sinh vật
#grid(columns: 2, gutter: 10pt, align: horizon,
  ..((1.2, true), (2.5, true), (4, true), (4, false)).map(((n, sv)) => hinh(w: 9cm, ctx => {
    let (A, B) = ((0, 0), (0, 1))
    vat-the("song", A, B, ngang: n, sinh-vat: sv)
    doan(A, B, dut: true)
    vat-the("nguoi", A, rong: 0.3cm, dy: -0.1cm)
    vat-the("cay", B, rong: 0.6cm)
  })),
  hinh(w: 9cm, ctx => { let (A, B) = ((0, 0), (0, 30)); vat-the("song", A, B, trai: 1.4, ngang: 42); doan(A, B) }),
  hinh(w: 9cm, ctx => { let (A, B) = ((0, 0), (4, 3)); vat-the("song", A, B, ngang: 6); doan(A, B) }),
)
