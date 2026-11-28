# مثال 9708 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق آخر حرف، ونطلع أقصر عنصر
# words filter long, map last, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9708-words-long-last-shortest.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket ocean lazy"), "t", "حالة 2")
تأكد_يساوي(ف("rocket data quick market"), "t", "حالة 3")
تأكد_يساوي(ف("lazy the pencil code moon rocket jumps list"), "l", "حالة 4")
تأكد_يساوي(ف("ocean brown jumps quick jumps ocean star"), "", "حالة 5")
