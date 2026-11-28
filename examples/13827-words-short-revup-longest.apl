# مثال 13827 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر
# words filter short, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13827-words-short-revup-longest.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "", "حالة 2")
تأكد_يساوي(ف("lazy rocket kayak window"), "KAYAK", "حالة 3")
تأكد_يساوي(ف("eye star window forest light tree stone"), "THGIL", "حالة 4")
تأكد_يساوي(ف("list bridge cloud banana purple planet bridge"), "DUOLC", "حالة 5")
