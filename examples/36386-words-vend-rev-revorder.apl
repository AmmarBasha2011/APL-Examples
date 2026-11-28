# مثال 36386 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter vend, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36386-words-vend-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["egnaro"], "حالة 2")
تأكد_يساوي(ف("night code data moon banana stone"), ["enots", "ananab", "atad", "edoc"], "حالة 3")
تأكد_يساوي(ف("cloud jumps quick winter garden"), [], "حالة 4")
تأكد_يساوي(ف("orange noon lazy brown item lazy moon winter brown"), ["egnaro"], "حالة 5")
