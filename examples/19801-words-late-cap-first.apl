# مثال 19801 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع أول عنصر
# words filter late, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19801-words-late-cap-first.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "Moon", "حالة 2")
تأكد_يساوي(ف("river lazy list kayak loop"), "River", "حالة 3")
تأكد_يساوي(ف("star bridge level bridge pencil jumps yellow planet"), "Star", "حالة 4")
تأكد_يساوي(ف("yellow data garden rocket level kayak moon lazy quick"), "Yellow", "حالة 5")
