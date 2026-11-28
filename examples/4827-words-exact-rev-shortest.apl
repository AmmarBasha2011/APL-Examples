# مثال 4827 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter exact, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/4827-words-exact-rev-shortest.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window"), "wodniw", "حالة 2")
تأكد_يساوي(ف("noon planet winter list"), "tenalp", "حالة 3")
تأكد_يساوي(ف("winter item night stone yellow noon stone river"), "retniw", "حالة 4")
تأكد_يساوي(ف("stone rocket radar bridge dog purple code"), "tekcor", "حالة 5")
