// thu-cot-kep.typ — KIỂM TRA biểu đồ cột kép
// Biên dịch:  typst compile thu-cot-kep.typ [--input ho-so=dethi|loigiai|beamer]
#import "../baigiang.typ": *

#let ho-so = sys.inputs.at("ho-so", default: "loigiai")
#show: de-toan.with(ho-so: ho-so, tieu-de: [Thử biểu đồ cột kép])

#tl(
  [Biểu đồ cột kép cho biết số học sinh nam và nữ của bốn lớp 8. Lớp nào có nhiều học sinh nữ nhất?
    #align(center, bieu-do-cot-kep(
      ([Nam], (18, 20, 17, 21)),
      ([Nữ], (22, 19, 24, 18)),
      gia-tri: ([8A], [8B], [8C], [8D]),
      ten-x: [Lớp], ten-y: [Số học sinh], luoi-ngang: true,
    ))],
  loi-giai: [Lớp 8C có nhiều học sinh nữ nhất (24 em).],
)

#tl(
  [Ba dãy, tên mục dài, số liệu lớn và một mục thiếu số liệu, chú giải ở trên.
    #align(center, bieu-do-cot-kep(
      ([Năm 2023], (1250, 980, 1430, 760)),
      ([Năm 2024], (1320, 1105, none, 815)),
      ([Năm 2025], (1475, 1210, 1390, 0)),
      gia-tri: ([Đồng bằng sông Hồng], [Tây Nguyên], [Đông Nam Bộ], [Đồng bằng sông Cửu Long]),
      ten-y: [Sản lượng (tấn)], chu-thich: "tren", w: 13cm,
    ))],
  loi-giai: [Xem biểu đồ.],
)

#tl(
  [Năm là số, số thập phân, màu tự chọn; bên phải là hình nhỏ, không chú giải.
    #align(center)[
      #bieu-do-cot-kep(
        ([Xuất khẩu], (2.5, 3.2, 4.1), rgb("#2e7d32")),
        ([Nhập khẩu], (2.8, 2.9, 3.6), rgb("#c5e1a5")),
        gia-tri: (2022, 2023, 2024), ten-x: [Năm], ten-y: [Tỉ USD], w: 8cm,
      )
      #h(8mm)
      #bieu-do-cot-kep(
        ([A], (3, 5)), ([B], (4, 2)),
        gia-tri: ("Tổ 1", "Tổ 2"), chu-thich: none, w: 6cm, h: 4cm,
        them: ctx => nhan((1.5, 5.4), text(fill: red)[ghi chú]),
      )]],
  loi-giai: [Xem biểu đồ.],
)
