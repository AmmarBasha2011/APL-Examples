# مثال 8230 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter vstart, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8230-words-vstart-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer apple"), ["a"], "حالة 2")
تأكد_يساوي(ف("noon night bridge tent"), [], "حالة 3")
تأكد_يساوي(ف("jumps level eye purple lazy bridge"), ["e"], "حالة 4")
تأكد_يساوي(ف("cloud garden tent dog ocean yellow dog"), ["o"], "حالة 5")
