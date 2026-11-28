# مثال 24635 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter nothe, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24635-words-nothe-stars-first.apl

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
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple banana night"), "*purple*", "حالة 2")
تأكد_يساوي(ف("lazy night lazy brown radar quick"), "*lazy*", "حالة 3")
تأكد_يساوي(ف("list level garden forest pencil stone code"), "*list*", "حالة 4")
تأكد_يساوي(ف("code market level forest summer forest brown"), "*code*", "حالة 5")
