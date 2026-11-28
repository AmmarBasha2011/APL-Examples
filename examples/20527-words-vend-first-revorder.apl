# مثال 20527 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter vend, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20527-words-vend-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("tent loop lazy winter level ocean"), [], "حالة 3")
تأكد_يساوي(ف("summer silver river winter quick noon eye brown"), ["e"], "حالة 4")
تأكد_يساوي(ف("data stone purple brown brown tent list ocean tent"), ["p", "s", "d"], "حالة 5")
