# مثال 29967 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29967-words-nothe-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone orange list"), ["stonestone", "orangeorange", "listlist"], "حالة 2")
تأكد_يساوي(ف("cloud window banana kayak yellow"), ["yellowyellow", "windowwindow", "kayakkayak", "cloudcloud", "bananabanana"], "حالة 3")
تأكد_يساوي(ف("kayak winter orange cloud kayak"), ["winterwinter", "orangeorange", "kayakkayak", "kayakkayak", "cloudcloud"], "حالة 4")
تأكد_يساوي(ف("tree tent eye item code stone winter"), ["winterwinter", "treetree", "tenttent", "stonestone", "itemitem", "eyeeye", "codecode"], "حالة 5")
