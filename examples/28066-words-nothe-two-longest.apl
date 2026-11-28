# مثال 28066 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع أطول عنصر
# words filter nothe, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28066-words-nothe-two-longest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog winter"), "do", "حالة 2")
تأكد_يساوي(ف("ocean radar jumps code star cloud"), "oc", "حالة 3")
تأكد_يساوي(ف("noon moon over code data window window data"), "no", "حالة 4")
تأكد_يساوي(ف("forest moon radar stone window tree silver tree"), "fo", "حالة 5")
