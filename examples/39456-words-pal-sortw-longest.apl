# مثال 39456 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع أطول عنصر
# words filter pal, map sortw, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39456-words-pal-sortw-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil stone"), "", "حالة 2")
تأكد_يساوي(ف("data winter list radar star the"), "aadrr", "حالة 3")
تأكد_يساوي(ف("over stone summer kayak night window planet"), "aakky", "حالة 4")
تأكد_يساوي(ف("banana garden brown silver yellow moon tent quick light"), "", "حالة 5")
