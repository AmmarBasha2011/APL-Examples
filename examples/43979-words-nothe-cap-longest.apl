# مثال 43979 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع أطول عنصر
# words filter nothe, map cap, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43979-words-nothe-cap-longest.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "Night", "حالة 2")
تأكد_يساوي(ف("the bridge eye forest purple cloud"), "Bridge", "حالة 3")
تأكد_يساوي(ف("item window pencil radar orange"), "Window", "حالة 4")
تأكد_يساوي(ف("purple silver summer purple orange tent light"), "Purple", "حالة 5")
