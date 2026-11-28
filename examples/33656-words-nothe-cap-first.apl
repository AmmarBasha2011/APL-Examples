# مثال 33656 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع أول عنصر
# words filter nothe, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33656-words-nothe-cap-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter yellow"), "Winter", "حالة 2")
تأكد_يساوي(ف("loop data data cloud stone light"), "Loop", "حالة 3")
تأكد_يساوي(ف("rocket summer moon eye ocean tree fox banana"), "Rocket", "حالة 4")
تأكد_يساوي(ف("radar cloud tree bridge forest moon"), "Radar", "حالة 5")
