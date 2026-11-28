# مثال 9965 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع أقصر عنصر
# words filter pal, map two, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9965-words-pal-two-shortest.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil code"), "", "حالة 2")
تأكد_يساوي(ف("silver silver garden noon tree banana"), "no", "حالة 3")
تأكد_يساوي(ف("cloud apple moon moon brown purple radar window"), "ra", "حالة 4")
تأكد_يساوي(ف("data loop quick the purple lazy"), "", "حالة 5")
