#import "../baigiang.typ": *
#let ho-so = sys.inputs.at("ho-so", default: "dethi")
#kieu-cau-hoi(hinh: "bo-tron", hien-o: false)
#show math.equation.where(block: false): it => math.display(it)
#show: de-toan.with(ho-so: ho-so, tieu-de: [Bài 8 - Biểu thức toạ độ], mon: [MÔN TOÁN 12],
  thoi-gian: "45 phút", truong: [TRƯỜNG THCS & THPT TÂN THÀNH], ma-de: "1203",
  hien-ho-ten: true, sbd: "sbd", hien-ma-de: true)
#phan[TRẮC NGHIỆM]
#tn([Trong không gian $O x y z$, cho $M(2;-2;-2)$ và $N(-4;7;4)$. Tọa độ trung điểm của đoạn $M N$ là],
  ([$(3; -9/2; -3)$], [$(-1; 5/2; 1)$], [$(1; -5/2; -1)$], True([$(-2; 5; 2)$])))
#tn([Trong không gian $O x y z$, cho tam giác $A B C$ có $A(-5;3;1)$, $B(1;1;-4)$ và $C(34;-49;-9)$. Trọng tâm của tam giác $A B C$ có tọa độ là],
  (True([$(10; -15; -4)$]), [$(15; -45/2; -6)$], [$(10;-15;4)$], [$(12;-15;4)$]))
#tn([Câu dài hai cột: chọn khẳng định đúng về phương trình mặt phẳng đi qua ba điểm đã cho trong không gian],
  ([Phương án dài một chút có phân số $1/2$ ở giữa nhé], True([Phương án không có phân số nào cả ở đây]), [$x = 3/4$ và $y = -5/6$ thoả mãn đề], [Phương án thường]))
#tn([Ba dòng đề. #lorem(40)], ([$A$], [$B$], [$C$], [$D$]))
