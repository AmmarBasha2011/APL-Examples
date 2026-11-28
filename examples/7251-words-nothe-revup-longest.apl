# مثال 7251 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر
# words filter nothe, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7251-words-nothe-revup-longest.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana eye yellow"), "ANANAB", "حالة 2")
تأكد_يساوي(ف("yellow item the winter"), "WOLLEY", "حالة 3")
تأكد_يساوي(ف("brown kayak purple jumps planet night summer stone"), "ELPRUP", "حالة 4")
تأكد_يساوي(ف("quick the tree light dog garden data noon night"), "NEDRAG", "حالة 5")
