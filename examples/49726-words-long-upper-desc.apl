# مثال 49726 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter long, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49726-words-long-upper-desc.apl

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
    لو طول(w) > 4:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon cloud ocean"), ["OCEAN", "CLOUD"], "حالة 2")
تأكد_يساوي(ف("ocean over stone planet level"), ["STONE", "PLANET", "OCEAN", "LEVEL"], "حالة 3")
تأكد_يساوي(ف("loop planet light banana the list ocean cloud"), ["PLANET", "OCEAN", "LIGHT", "CLOUD", "BANANA"], "حالة 4")
تأكد_يساوي(ف("noon kayak code rocket banana over light code"), ["ROCKET", "LIGHT", "KAYAK", "BANANA"], "حالة 5")
