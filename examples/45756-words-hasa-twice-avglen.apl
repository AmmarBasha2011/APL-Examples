# مثال 45756 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter hasa, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45756-words-hasa-twice-avglen.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil the"), 0, "حالة 2")
تأكد_يساوي(ف("moon list eye yellow jumps"), 0, "حالة 3")
تأكد_يساوي(ف("yellow noon code forest bridge apple data purple"), 9, "حالة 4")
تأكد_يساوي(ف("stone window bridge night moon ocean tree"), 10, "حالة 5")
