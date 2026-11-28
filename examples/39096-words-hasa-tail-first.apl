# مثال 39096 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بدون أول حرف، ونطلع أول عنصر
# words filter hasa, map tail, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39096-words-hasa-tail-first.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "", "حالة 2")
تأكد_يساوي(ف("stone summer eye summer quick stone"), "", "حالة 3")
تأكد_يساوي(ف("night cloud star yellow summer planet"), "tar", "حالة 4")
تأكد_يساوي(ف("silver summer over over tent planet night tree"), "lanet", "حالة 5")
