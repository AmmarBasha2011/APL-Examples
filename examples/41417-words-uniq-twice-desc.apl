# مثال 41417 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41417-words-uniq-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["bridgebridge"], "حالة 2")
تأكد_يساوي(ف("loop tree cloud forest apple"), ["forestforest", "cloudcloud"], "حالة 3")
تأكد_يساوي(ف("ocean data list jumps brown bridge"), ["oceanocean", "listlist", "jumpsjumps", "brownbrown", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("quick quick item over summer level night"), ["quickquick", "quickquick", "overover", "nightnight", "itemitem"], "حالة 5")
