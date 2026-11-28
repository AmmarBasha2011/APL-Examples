# مثال 22512 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter hasa, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22512-words-hasa-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window code"), "", "حالة 2")
تأكد_يساوي(ف("kayak moon noon forest tree"), "*kayak*", "حالة 3")
تأكد_يساوي(ف("yellow forest planet window purple"), "*planet*", "حالة 4")
تأكد_يساوي(ف("over apple brown fox pencil yellow light the"), "*apple*", "حالة 5")
