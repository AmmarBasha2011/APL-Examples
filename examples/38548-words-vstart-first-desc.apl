# مثال 38548 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter vstart, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38548-words-vstart-first-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("data list yellow loop star stone"), [], "حالة 3")
تأكد_يساوي(ف("summer item garden eye cloud forest window"), ["i", "e"], "حالة 4")
تأكد_يساوي(ف("bridge over silver silver rocket rocket jumps stone"), ["o"], "حالة 5")
