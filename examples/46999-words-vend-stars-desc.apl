# مثال 46999 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46999-words-vend-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox purple quick"), ["*purple*"], "حالة 2")
تأكد_يساوي(ف("moon market banana yellow eye list"), ["*eye*", "*banana*"], "حالة 3")
تأكد_يساوي(ف("noon garden forest purple moon window forest"), ["*purple*"], "حالة 4")
تأكد_يساوي(ف("window orange rocket data list forest data river brown"), ["*orange*", "*data*", "*data*"], "حالة 5")
