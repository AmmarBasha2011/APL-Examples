# مثال 8636 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع أول عنصر
# words filter nothe, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8636-words-nothe-two-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver"), "si", "حالة 2")
تأكد_يساوي(ف("light tent lazy tent"), "li", "حالة 3")
تأكد_يساوي(ف("ocean data stone dog list forest orange window"), "oc", "حالة 4")
تأكد_يساوي(ف("light dog purple yellow silver list jumps winter"), "li", "حالة 5")
