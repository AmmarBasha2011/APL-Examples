# مثال 8776 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع أطول عنصر
# words filter nothe, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8776-words-nothe-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star dog"), "STAR", "حالة 2")
تأكد_يساوي(ف("stone yellow kayak eye star purple"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("loop orange orange summer moon light"), "ORANGE", "حالة 4")
تأكد_يساوي(ف("code apple purple banana the loop yellow the moon"), "PURPLE", "حالة 5")
