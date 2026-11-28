# مثال 34091 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter early, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34091-words-early-twice-desc.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree night"), [], "حالة 2")
تأكد_يساوي(ف("eye purple item garden pencil window"), ["itemitem", "gardengarden", "eyeeye"], "حالة 3")
تأكد_يساوي(ف("level bridge eye stone the"), ["levellevel", "eyeeye", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("star fox silver item pencil loop stone"), ["looploop", "itemitem", "foxfox"], "حالة 5")
