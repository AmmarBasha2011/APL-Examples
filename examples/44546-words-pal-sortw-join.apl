# مثال 44546 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter pal, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44546-words-pal-sortw-join.apl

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
    لو w == w[::-1]:
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list code"), "", "حالة 2")
تأكد_يساوي(ف("eye over stone jumps list"), "eey", "حالة 3")
تأكد_يساوي(ف("orange rocket garden bridge loop cloud stone"), "", "حالة 4")
تأكد_يساوي(ف("list radar brown ocean ocean ocean"), "aadrr", "حالة 5")
