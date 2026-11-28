# مثال 32056 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter evlen, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32056-words-evlen-rev-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil apple moon"), 2, "حالة 2")
تأكد_يساوي(ف("river night tree code night"), 2, "حالة 3")
تأكد_يساوي(ف("jumps planet garden kayak apple orange"), 3, "حالة 4")
تأكد_يساوي(ف("tent light orange the data pencil radar night"), 4, "حالة 5")
