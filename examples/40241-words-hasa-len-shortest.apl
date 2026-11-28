# مثال 40241 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر
# words filter hasa, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40241-words-hasa-len-shortest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "", "حالة 2")
تأكد_يساوي(ف("window light river brown"), "", "حالة 3")
تأكد_يساوي(ف("bridge quick brown silver planet yellow silver over"), "6", "حالة 4")
تأكد_يساوي(ف("pencil river stone data ocean the summer"), "4", "حالة 5")
