# مثال 10530 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter evlen, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10530-words-evlen-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer banana"), "ummer anana", "حالة 2")
تأكد_يساوي(ف("loop river fox eye lazy loop"), "oop azy oop", "حالة 3")
تأكد_يساوي(ف("pencil the river rocket light"), "encil ocket", "حالة 4")
تأكد_يساوي(ف("winter river noon list over forest orange noon lazy"), "inter oon ist ver orest range oon azy", "حالة 5")
