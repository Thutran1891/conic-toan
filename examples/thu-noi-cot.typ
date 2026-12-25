#import "../baigiang.typ": *
#let ho-so = sys.inputs.at("ho-so", default: "dethi")
#show: de-toan.with(ho-so: ho-so, ma-de: sys.inputs.at("ma", default: "0101"), hoan-vi: sys.inputs.at("tron", default: "0") == "1")
#set math.equation(numbering: none)
_Từ câu 1 đến câu 4, thí sinh ghép mỗi nội dung ở cột bên trái với một nội dung ở cột bên phải để được khẳng định đúng._

#nc(
  [Cho hàm số $y = f(x)$ xác định và có bảng biến thiên trên $[-2; 4]$ như sau:
    #align(center, bbt(x: (-2, -1, 3, 4), dau: ([], $+$, $0$, $-$, $0$, $+$, []), gia-tri: (-1, 6, -26, -19), huong: ("len", "xuong", "len"), rong-cot: 2cm)) ],
  (
    [Hàm số $f(x)$ đạt cực đại tại điểm $x_"cđ" =$], [Hàm số $f(x)$ đạt cực tiểu tại điểm $x_"ct" =$],
    [Giá trị cực đại của hàm số $f(x)$ là $y_"cđ" =$], [Giá trị cực tiểu của hàm số $f(x)$ là $y_"ct" =$],
  ),
  ([$3$], [$-26$], [$-1$], [$-2$], [$6$], [$-19$]), dap-an: "CAEB",
  loigiai: [Từ bảng biến thiên, hàm số đạt cực đại tại $x = -1$, $y_"cđ" = 6$; đạt cực tiểu tại $x = 3$, $y_"ct" = -26$.],
)

#nc(
  [Trong không gian $O x y z$, cho mặt phẳng $(P): 2x - y + z - 2 = 0$ và ba điểm $A(1; -1; 0)$, $B(2; 0; 1)$, $C(1; 2; -1)$.],
  (
    ([Phương trình mặt phẳng đi qua điểm $A$ và vuông góc với đường thẳng $B C$ là], [$x - 2y + 2z - 3 = 0$]),
    ([Phương trình mặt phẳng đi qua điểm $A$ và song song với mặt phẳng $(P)$ là], [$2x - y + z - 3 = 0$]),
    ([Phương trình mặt phẳng đi qua ba điểm $A$, $B$, $C$ là], [$4x - y - 3z - 5 = 0$]),
    ([Phương trình mặt phẳng đi qua hai điểm $A$, $B$ và vuông góc với mặt phẳng $(P)$ là], [$2x + y - 3z - 1 = 0$]),
  ),
  nhieu: ([$x + y + z = 0$], [$2x - y + 3z - 3 = 0$]),
  loigiai: [
    1) $arrow(B C) = (-1; 2; -2)$ nên mặt phẳng là $x - 2y + 2z - 3 = 0$.

    2) Thay toạ độ $A$ được $2x - y + z - 3 = 0$.
  ],
)

#nc([Quan sát hình bên. Ghép mỗi vật với số đo phù hợp.],
  (([Chiều cao hải đăng], [$30$ m]), ([Chiều dài con tàu], [$frac(25, 2)$ m]), ([Góc nhìn], [$30 degree$])),
  nhieu: ([$3$ km],), dau-cot: ([Cột I], [Cột II]), o-dien: true,
  fig: hinh(w: 4cm, ctx => { let C = (0, 0); let D = (0, 5); let T = (7, 0); vat-the("hai-dang", C, D); vat-the("tau", T); doan(T, D); doan(C, T) }))

#tn([Câu trắc nghiệm xen giữa], (True([$1$]), [$2$], [$3$], [$4$]))
#bang-dap-an()
