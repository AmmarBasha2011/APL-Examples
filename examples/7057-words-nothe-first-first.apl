# مثال 7057 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع أول عنصر
# words filter nothe, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7057-words-nothe-first-first.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet"), "p", "حالة 2")
تأكد_يساوي(ف("window planet the light loop level"), "w", "حالة 3")
تأكد_يساوي(ف("banana stone kayak brown river"), "b", "حالة 4")
تأكد_يساوي(ف("pencil light jumps river brown purple"), "p", "حالة 5")
