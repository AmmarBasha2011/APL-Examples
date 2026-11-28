# مثال 49633 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter vend, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49633-words-vend-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), [], "حالة 2")
تأكد_يساوي(ف("stone the code cloud"), ["c4", "s5", "t3"], "حالة 3")
تأكد_يساوي(ف("code forest tree loop data summer list"), ["c4", "d4", "t4"], "حالة 4")
تأكد_يساوي(ف("light pencil orange night window rocket bridge yellow pencil"), ["b6", "o6"], "حالة 5")
