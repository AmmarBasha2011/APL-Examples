# مثال 44343 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أول عنصر
# words filter nothe, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44343-words-nothe-same-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver river bridge"), "silver", "حالة 2")
تأكد_يساوي(ف("tree night kayak stone purple"), "tree", "حالة 3")
تأكد_يساوي(ف("pencil winter light data cloud fox pencil fox"), "pencil", "حالة 4")
تأكد_يساوي(ف("purple silver tree tent noon data"), "purple", "حالة 5")
