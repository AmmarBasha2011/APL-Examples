# مثال 33925 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع آخر عنصر
# words filter nothe, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33925-words-nothe-first-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet radar"), "r", "حالة 2")
تأكد_يساوي(ف("stone eye quick silver orange"), "o", "حالة 3")
تأكد_يساوي(ف("light market window apple planet"), "p", "حالة 4")
تأكد_يساوي(ف("night orange star code lazy noon garden"), "g", "حالة 5")
