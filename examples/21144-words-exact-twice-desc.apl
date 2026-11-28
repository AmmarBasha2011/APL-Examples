# مثال 21144 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter exact, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21144-words-exact-twice-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean"), [], "حالة 2")
تأكد_يساوي(ف("silver summer planet banana summer list"), ["summersummer", "summersummer", "silversilver", "planetplanet", "bananabanana"], "حالة 3")
تأكد_يساوي(ف("level star planet pencil market yellow"), ["yellowyellow", "planetplanet", "pencilpencil", "marketmarket"], "حالة 4")
تأكد_يساوي(ف("tree quick ocean river pencil kayak winter tent the"), ["winterwinter", "pencilpencil"], "حالة 5")
