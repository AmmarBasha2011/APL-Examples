# مثال 27365 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter vstart, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27365-words-vstart-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox tent"), [], "حالة 2")
تأكد_يساوي(ف("moon eye cloud list"), ["*eye*"], "حالة 3")
تأكد_يساوي(ف("lazy brown bridge window moon"), [], "حالة 4")
تأكد_يساوي(ف("window market rocket planet moon list quick item noon"), ["*item*"], "حالة 5")
