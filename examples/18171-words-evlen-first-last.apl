# مثال 18171 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع آخر عنصر
# words filter evlen, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18171-words-evlen-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple pencil tree"), "t", "حالة 2")
تأكد_يساوي(ف("orange banana item tent yellow pencil"), "p", "حالة 3")
تأكد_يساوي(ف("yellow item garden level kayak list rocket loop"), "l", "حالة 4")
تأكد_يساوي(ف("dog fox yellow orange window lazy apple"), "l", "حالة 5")
