# مثال 33010 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter vstart, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33010-words-vstart-tag-desc.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge jumps loop"), [], "حالة 2")
تأكد_يساوي(ف("the quick kayak loop"), [], "حالة 3")
تأكد_يساوي(ف("rocket star forest winter eye orange data tent"), ["o6", "e3"], "حالة 4")
تأكد_يساوي(ف("data jumps brown orange kayak winter apple data"), ["o6", "a5"], "حالة 5")
