# مثال 13235 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter vend, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13235-words-vend-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter"), [], "حالة 2")
تأكد_يساوي(ف("level summer summer apple orange"), ["*apple*", "*orange*"], "حالة 3")
تأكد_يساوي(ف("river yellow over winter forest stone"), ["*stone*"], "حالة 4")
تأكد_يساوي(ف("ocean bridge dog planet night fox item jumps bridge"), ["*bridge*", "*bridge*"], "حالة 5")
