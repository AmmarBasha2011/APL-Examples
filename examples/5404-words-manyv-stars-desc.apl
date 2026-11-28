# مثال 5404 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter manyv, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5404-words-manyv-stars-desc.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox quick"), ["*quick*"], "حالة 2")
تأكد_يساوي(ف("moon quick item bridge"), ["*quick*", "*moon*", "*item*", "*bridge*"], "حالة 3")
تأكد_يساوي(ف("tree data stone item winter brown star banana"), ["*winter*", "*tree*", "*stone*", "*item*", "*data*", "*banana*"], "حالة 4")
تأكد_يساوي(ف("garden over yellow stone code dog window"), ["*yellow*", "*window*", "*stone*", "*over*", "*garden*", "*code*"], "حالة 5")
