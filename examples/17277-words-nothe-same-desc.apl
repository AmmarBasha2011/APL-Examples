# مثال 17277 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17277-words-nothe-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light fox dog"), ["light", "fox", "dog"], "حالة 2")
تأكد_يساوي(ف("cloud summer market banana planet market"), ["summer", "planet", "market", "market", "cloud", "banana"], "حالة 3")
تأكد_يساوي(ف("forest level the eye moon noon"), ["noon", "moon", "level", "forest", "eye"], "حالة 4")
تأكد_يساوي(ف("cloud bridge fox cloud apple yellow"), ["yellow", "fox", "cloud", "cloud", "bridge", "apple"], "حالة 5")
