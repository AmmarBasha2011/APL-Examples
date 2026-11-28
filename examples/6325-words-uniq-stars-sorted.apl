# مثال 6325 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter uniq, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6325-words-uniq-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye summer window"), [], "حالة 2")
تأكد_يساوي(ف("data kayak fox the"), ["*fox*", "*the*"], "حالة 3")
تأكد_يساوي(ف("lazy radar eye data rocket quick"), ["*lazy*", "*quick*", "*rocket*"], "حالة 4")
تأكد_يساوي(ف("winter banana brown ocean summer light dog brown river"), ["*brown*", "*brown*", "*dog*", "*light*", "*ocean*", "*winter*"], "حالة 5")
