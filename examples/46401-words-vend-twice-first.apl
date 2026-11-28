# مثال 46401 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع أول عنصر
# words filter vend, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46401-words-vend-twice-first.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden bridge"), "bridgebridge", "حالة 2")
تأكد_يساوي(ف("apple window jumps cloud stone moon"), "appleapple", "حالة 3")
تأكد_يساوي(ف("purple tree rocket loop tent"), "purplepurple", "حالة 4")
تأكد_يساوي(ف("fox fox winter garden jumps window loop silver"), "", "حالة 5")
