# مثال 37866 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter early, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37866-words-early-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet yellow garden"), ["*garden*"], "حالة 2")
تأكد_يساوي(ف("lazy noon banana window forest bridge"), ["*lazy*", "*forest*", "*bridge*", "*banana*"], "حالة 3")
تأكد_يساوي(ف("ocean stone list star star level kayak silver"), ["*list*", "*level*", "*kayak*"], "حالة 4")
تأكد_يساوي(ف("cloud purple yellow fox noon cloud fox radar eye"), ["*fox*", "*fox*", "*eye*", "*cloud*", "*cloud*"], "حالة 5")
