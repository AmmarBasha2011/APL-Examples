# مثال 11508 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter early, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11508-words-early-stars-sorted.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps over quick"), ["*jumps*"], "حالة 2")
تأكد_يساوي(ف("fox tent planet data forest"), ["*data*", "*forest*", "*fox*"], "حالة 3")
تأكد_يساوي(ف("forest cloud loop level bridge item"), ["*bridge*", "*cloud*", "*forest*", "*item*", "*level*", "*loop*"], "حالة 4")
تأكد_يساوي(ف("cloud apple quick lazy eye river eye"), ["*apple*", "*cloud*", "*eye*", "*eye*", "*lazy*"], "حالة 5")
