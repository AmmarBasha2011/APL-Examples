# مثال 26605 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26605-words-nothe-stars-desc.apl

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
    لو w != "the":
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple banana"), ["*purple*", "*banana*"], "حالة 2")
تأكد_يساوي(ف("winter noon yellow tree noon jumps"), ["*yellow*", "*winter*", "*tree*", "*noon*", "*noon*", "*jumps*"], "حالة 3")
تأكد_يساوي(ف("lazy stone dog cloud eye rocket radar forest"), ["*stone*", "*rocket*", "*radar*", "*lazy*", "*forest*", "*eye*", "*dog*", "*cloud*"], "حالة 4")
تأكد_يساوي(ف("rocket night kayak the purple market night over"), ["*rocket*", "*purple*", "*over*", "*night*", "*night*", "*market*", "*kayak*"], "حالة 5")
