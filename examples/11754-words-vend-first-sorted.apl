# مثال 11754 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter vend, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11754-words-vend-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest night"), [], "حالة 2")
تأكد_يساوي(ف("light purple pencil moon kayak"), ["p"], "حالة 3")
تأكد_يساوي(ف("yellow forest star stone pencil planet orange"), ["o", "s"], "حالة 4")
تأكد_يساوي(ف("pencil dog fox quick ocean bridge"), ["b"], "حالة 5")
