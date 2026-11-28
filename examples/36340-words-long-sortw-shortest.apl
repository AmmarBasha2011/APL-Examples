# مثال 36340 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر
# words filter long, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36340-words-long-sortw-shortest.apl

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
    لو طول(w) > 3:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog loop radar"), "loop", "حالة 2")
تأكد_يساوي(ف("loop dog banana apple garden list"), "loop", "حالة 3")
تأكد_يساوي(ف("winter pencil winter summer night purple data"), "aadt", "حالة 4")
تأكد_يساوي(ف("winter ocean window over summer bridge forest"), "eorv", "حالة 5")
