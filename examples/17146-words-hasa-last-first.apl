# مثال 17146 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع أول عنصر
# words filter hasa, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17146-words-hasa-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "n", "حالة 2")
تأكد_يساوي(ف("over river purple list banana banana"), "a", "حالة 3")
تأكد_يساوي(ف("brown bridge loop apple moon"), "e", "حالة 4")
تأكد_يساوي(ف("light yellow radar list quick list winter lazy"), "r", "حالة 5")
