# مثال 39204 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter hasa, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39204-words-hasa-rev-shortest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "", "حالة 2")
تأكد_يساوي(ف("yellow noon rocket yellow apple"), "elppa", "حالة 3")
تأكد_يساوي(ف("kayak data noon planet jumps purple"), "atad", "حالة 4")
تأكد_يساوي(ف("ocean winter river eye lazy cloud over the data"), "yzal", "حالة 5")
