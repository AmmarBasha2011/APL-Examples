# مثال 30055 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أول عنصر
# words filter hasa, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30055-words-hasa-first-first.apl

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
    لو "a" في w:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy dog the"), "l", "حالة 2")
تأكد_يساوي(ف("orange garden banana over purple"), "o", "حالة 3")
تأكد_يساوي(ف("kayak window lazy light banana fox bridge fox"), "k", "حالة 4")
تأكد_يساوي(ف("over bridge data level light list"), "d", "حالة 5")
