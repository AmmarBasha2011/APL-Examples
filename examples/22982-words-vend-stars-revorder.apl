# مثال 22982 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب
# words filter vend, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22982-words-vend-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown item"), [], "حالة 2")
تأكد_يساوي(ف("list orange apple planet market cloud"), ["*apple*", "*orange*"], "حالة 3")
تأكد_يساوي(ف("river tent garden window silver tree planet"), ["*tree*"], "حالة 4")
تأكد_يساوي(ف("lazy star banana purple tree garden"), ["*tree*", "*purple*", "*banana*"], "حالة 5")
