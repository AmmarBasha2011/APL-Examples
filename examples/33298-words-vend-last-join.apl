# مثال 33298 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter vend, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33298-words-vend-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the moon"), "e", "حالة 2")
تأكد_يساوي(ف("orange apple pencil river tent"), "e e", "حالة 3")
تأكد_يساوي(ف("purple item planet banana tree"), "e a e", "حالة 4")
تأكد_يساوي(ف("loop window winter silver moon ocean tent rocket bridge"), "e", "حالة 5")
