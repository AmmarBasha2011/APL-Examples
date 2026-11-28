# مثال 37745 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع متوسط الطول (قسمة صحيحة)
# words filter hasa, map cap, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37745-words-hasa-cap-avglen.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana"), 6, "حالة 2")
تأكد_يساوي(ف("river tree summer radar silver moon"), 5, "حالة 3")
تأكد_يساوي(ف("orange list jumps list winter eye ocean window"), 5, "حالة 4")
تأكد_يساوي(ف("planet banana yellow the tree ocean bridge level"), 5, "حالة 5")
