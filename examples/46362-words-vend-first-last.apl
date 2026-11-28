# مثال 46362 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع آخر عنصر
# words filter vend, map first, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46362-words-vend-first-last.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak garden"), "", "حالة 2")
تأكد_يساوي(ف("jumps cloud radar stone bridge winter"), "b", "حالة 3")
تأكد_يساوي(ف("star orange the fox star"), "t", "حالة 4")
تأكد_يساوي(ف("radar moon moon silver winter data silver window"), "d", "حالة 5")
