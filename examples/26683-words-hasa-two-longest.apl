# مثال 26683 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع أطول عنصر
# words filter hasa, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26683-words-hasa-two-longest.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data window pencil"), "da", "حالة 2")
تأكد_يساوي(ف("light apple lazy item"), "ap", "حالة 3")
تأكد_يساوي(ف("quick orange code star fox"), "or", "حالة 4")
تأكد_يساوي(ف("market quick lazy winter river yellow night lazy"), "ma", "حالة 5")
