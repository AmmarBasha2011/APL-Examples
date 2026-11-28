# مثال 17428 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر
# words filter hasa, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17428-words-hasa-cap-shortest.apl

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
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown ocean list"), "Ocean", "حالة 2")
تأكد_يساوي(ف("code forest quick ocean"), "Ocean", "حالة 3")
تأكد_يساوي(ف("code star noon ocean fox code"), "Star", "حالة 4")
تأكد_يساوي(ف("rocket brown item light planet river"), "Planet", "حالة 5")
