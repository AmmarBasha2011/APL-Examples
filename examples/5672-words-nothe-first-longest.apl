# مثال 5672 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع أطول عنصر
# words filter nothe, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5672-words-nothe-first-longest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "l", "حالة 2")
تأكد_يساوي(ف("forest pencil the tree yellow"), "f", "حالة 3")
تأكد_يساوي(ف("banana jumps river ocean data loop level noon"), "b", "حالة 4")
تأكد_يساوي(ف("item lazy item dog river noon rocket pencil"), "i", "حالة 5")
