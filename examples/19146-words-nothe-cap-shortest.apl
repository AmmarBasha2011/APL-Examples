# مثال 19146 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر
# words filter nothe, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19146-words-nothe-cap-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "Code", "حالة 2")
تأكد_يساوي(ف("river apple tent purple"), "Tent", "حالة 3")
تأكد_يساوي(ف("code tree yellow tent item"), "Code", "حالة 4")
تأكد_يساوي(ف("purple apple star window window summer item"), "Star", "حالة 5")
