# مثال 22673 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع أقصر عنصر
# words filter vend, map tail, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22673-words-vend-tail-shortest.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden eye forest"), "ye", "حالة 2")
تأكد_يساوي(ف("dog loop loop brown"), "", "حالة 3")
تأكد_يساوي(ف("item garden star orange apple level"), "pple", "حالة 4")
تأكد_يساوي(ف("lazy purple lazy radar summer lazy brown apple night"), "pple", "حالة 5")
