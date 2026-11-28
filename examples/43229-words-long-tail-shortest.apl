# مثال 43229 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر
# words filter long, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43229-words-long-tail-shortest.apl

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
    لو طول(w) > 3:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow loop window"), "oop", "حالة 2")
تأكد_يساوي(ف("river planet stone night"), "iver", "حالة 3")
تأكد_يساوي(ف("forest loop market loop river light purple planet"), "oop", "حالة 4")
تأكد_يساوي(ف("banana star moon dog quick pencil brown item"), "tar", "حالة 5")
