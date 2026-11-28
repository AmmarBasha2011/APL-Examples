# مثال 48722 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع أطول عنصر
# words filter evlen, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48722-words-evlen-rev-longest.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon jumps"), "noon", "حالة 2")
تأكد_يساوي(ف("planet purple the dog purple noon"), "tenalp", "حالة 3")
تأكد_يساوي(ف("stone level the bridge bridge"), "egdirb", "حالة 4")
تأكد_يساوي(ف("list jumps data over kayak brown winter banana"), "retniw", "حالة 5")
