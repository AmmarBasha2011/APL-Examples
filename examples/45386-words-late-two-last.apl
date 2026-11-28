# مثال 45386 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع آخر عنصر
# words filter late, map two, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45386-words-late-two-last.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean bridge fox"), "oc", "حالة 2")
تأكد_يساوي(ف("level tree noon pencil noon brown"), "no", "حالة 3")
تأكد_يساوي(ف("star planet stone dog moon summer summer the"), "th", "حالة 4")
تأكد_يساوي(ف("brown lazy list star data code lazy"), "st", "حالة 5")
