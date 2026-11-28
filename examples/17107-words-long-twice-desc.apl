# مثال 17107 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter long, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17107-words-long-twice-desc.apl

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
    لو طول(w) > 3:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the brown"), ["brownbrown"], "حالة 2")
تأكد_يساوي(ف("ocean winter quick data"), ["winterwinter", "quickquick", "oceanocean", "datadata"], "حالة 3")
تأكد_يساوي(ف("cloud tent level pencil dog winter planet quick"), ["winterwinter", "tenttent", "quickquick", "planetplanet", "pencilpencil", "levellevel", "cloudcloud"], "حالة 4")
تأكد_يساوي(ف("pencil bridge cloud eye garden level winter jumps forest"), ["winterwinter", "pencilpencil", "levellevel", "jumpsjumps", "gardengarden", "forestforest", "cloudcloud", "bridgebridge"], "حالة 5")
