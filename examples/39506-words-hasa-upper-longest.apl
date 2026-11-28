# مثال 39506 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع أطول عنصر
# words filter hasa, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39506-words-hasa-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud cloud stone"), "", "حالة 2")
تأكد_يساوي(ف("noon pencil ocean brown rocket brown"), "OCEAN", "حالة 3")
تأكد_يساوي(ف("yellow market dog yellow quick market bridge orange"), "MARKET", "حالة 4")
تأكد_يساوي(ف("item river planet the stone eye garden"), "PLANET", "حالة 5")
