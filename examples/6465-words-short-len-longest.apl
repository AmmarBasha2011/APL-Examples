# مثال 6465 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق طول الكلمة كنص، ونطلع أطول عنصر
# words filter short, map len, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6465-words-short-len-longest.apl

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
    لو طول(w) < 6:
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over tent planet"), "4", "حالة 2")
تأكد_يساوي(ف("forest jumps forest lazy night quick"), "5", "حالة 3")
تأكد_يساوي(ف("yellow data forest light silver"), "4", "حالة 4")
تأكد_يساوي(ف("bridge forest window winter summer brown winter"), "5", "حالة 5")
