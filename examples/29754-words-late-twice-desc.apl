# مثال 29754 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter late, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29754-words-late-twice-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), [], "حالة 2")
تأكد_يساوي(ف("light silver kayak orange"), ["silversilver", "orangeorange"], "حالة 3")
تأكد_يساوي(ف("tree yellow ocean night garden list winter star"), ["yellowyellow", "winterwinter", "treetree", "starstar", "oceanocean", "nightnight"], "حالة 4")
تأكد_يساوي(ف("purple radar fox cloud light the"), ["thethe", "radarradar", "purplepurple"], "حالة 5")
