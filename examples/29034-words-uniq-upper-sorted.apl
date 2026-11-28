# مثال 29034 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter uniq, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29034-words-uniq-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("radar planet apple light bridge market"), ["BRIDGE", "LIGHT", "MARKET", "PLANET"], "حالة 3")
تأكد_يساوي(ف("planet the market planet garden level"), ["GARDEN", "MARKET", "PLANET", "PLANET", "THE"], "حالة 4")
تأكد_يساوي(ف("noon noon bridge market quick the dog tree winter"), ["BRIDGE", "DOG", "MARKET", "QUICK", "THE", "WINTER"], "حالة 5")
