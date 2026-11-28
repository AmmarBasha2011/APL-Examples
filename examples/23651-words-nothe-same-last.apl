# مثال 23651 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع آخر عنصر
# words filter nothe, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23651-words-nothe-same-last.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown"), "brown", "حالة 2")
تأكد_يساوي(ف("the code noon quick"), "quick", "حالة 3")
تأكد_يساوي(ف("item ocean over bridge summer item"), "item", "حالة 4")
تأكد_يساوي(ف("tree star yellow purple lazy bridge tree"), "tree", "حالة 5")
