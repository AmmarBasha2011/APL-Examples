# مثال 20828 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أول عنصر
# words filter nothe, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20828-words-nothe-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "appleapple", "حالة 2")
تأكد_يساوي(ف("over pencil lazy garden brown"), "overover", "حالة 3")
تأكد_يساوي(ف("light dog fox eye kayak brown"), "lightlight", "حالة 4")
تأكد_يساوي(ف("bridge winter planet planet ocean jumps night yellow"), "bridgebridge", "حالة 5")
