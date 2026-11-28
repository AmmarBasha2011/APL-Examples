# مثال 17175 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع الدمج من غير مسافة
# words filter pal, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17175-words-pal-two-cat.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple forest"), "", "حالة 2")
تأكد_يساوي(ف("apple stone loop window stone cloud"), "", "حالة 3")
تأكد_يساوي(ف("silver star level planet kayak light the rocket"), "leka", "حالة 4")
تأكد_يساوي(ف("lazy ocean tent code noon over over star"), "no", "حالة 5")
