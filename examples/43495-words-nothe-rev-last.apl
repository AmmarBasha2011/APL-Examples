# مثال 43495 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع آخر عنصر
# words filter nothe, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43495-words-nothe-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer purple bridge"), "egdirb", "حالة 2")
تأكد_يساوي(ف("night summer data level"), "level", "حالة 3")
تأكد_يساوي(ف("kayak eye river window rocket tent dog"), "god", "حالة 4")
تأكد_يساوي(ف("moon noon kayak banana over the star fox loop"), "pool", "حالة 5")
