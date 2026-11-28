# مثال 49946 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter uniq, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49946-words-uniq-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["MARKET"], "حالة 2")
تأكد_يساوي(ف("planet purple purple radar"), ["PLANET"], "حالة 3")
تأكد_يساوي(ف("summer fox window river tree garden quick stone"), ["STONE", "QUICK", "GARDEN", "FOX"], "حالة 4")
تأكد_يساوي(ف("market ocean star market ocean data"), ["STAR", "OCEAN", "OCEAN", "MARKET", "MARKET"], "حالة 5")
