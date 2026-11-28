# مثال 24413 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24413-words-uniq-stars-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet"), ["*planet*"], "حالة 2")
تأكد_يساوي(ف("purple winter cloud summer radar"), ["*winter*", "*cloud*"], "حالة 3")
تأكد_يساوي(ف("data moon night data river stone eye"), ["*stone*", "*night*"], "حالة 4")
تأكد_يساوي(ف("data forest tree garden fox item star"), ["*star*", "*item*", "*garden*", "*fox*", "*forest*"], "حالة 5")
