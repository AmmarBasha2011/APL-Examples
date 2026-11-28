# مثال 28196 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق عكس الكلمة، ونطلع أول عنصر
# words filter long, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28196-words-long-rev-first.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item noon cloud"), "", "حالة 2")
تأكد_يساوي(ف("tent stone moon window"), "wodniw", "حالة 3")
تأكد_يساوي(ف("silver summer over list fox tree radar eye"), "revlis", "حالة 4")
تأكد_يساوي(ف("brown dog eye pencil data kayak rocket"), "licnep", "حالة 5")
