# مثال 17070 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع آخر عنصر
# words filter hasa, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17070-words-hasa-first-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket rocket summer"), "", "حالة 2")
تأكد_يساوي(ف("noon garden dog jumps stone"), "g", "حالة 3")
تأكد_يساوي(ف("forest data lazy code over window brown moon"), "l", "حالة 4")
تأكد_يساوي(ف("market purple item tent forest stone code"), "m", "حالة 5")
