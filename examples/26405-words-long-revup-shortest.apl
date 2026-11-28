# مثال 26405 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر
# words filter long, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26405-words-long-revup-shortest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter loop level"), "RETNIW", "حالة 2")
تأكد_يساوي(ف("yellow banana cloud star over brown"), "WOLLEY", "حالة 3")
تأكد_يساوي(ف("star light data ocean stone pencil apple river"), "LICNEP", "حالة 4")
تأكد_يساوي(ف("light moon dog brown eye cloud"), "", "حالة 5")
