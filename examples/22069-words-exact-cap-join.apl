# مثال 22069 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter exact, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22069-words-exact-cap-join.apl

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
    لو طول(w) == 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest yellow"), "", "حالة 2")
تأكد_يساوي(ف("moon over fox tent fox"), "Moon Over Tent", "حالة 3")
تأكد_يساوي(ف("bridge loop brown market list winter item fox"), "Loop List Item", "حالة 4")
تأكد_يساوي(ف("data market ocean summer purple fox winter forest yellow"), "Data", "حالة 5")
