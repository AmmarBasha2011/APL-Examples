# مثال 23856 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي
# words filter early, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23856-words-early-twice-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge tent"), ["bridgebridge"], "حالة 2")
تأكد_يساوي(ف("lazy orange star silver item light"), ["itemitem", "lazylazy", "lightlight"], "حالة 3")
تأكد_يساوي(ف("data level level cloud pencil item brown"), ["brownbrown", "cloudcloud", "datadata", "itemitem", "levellevel", "levellevel"], "حالة 4")
تأكد_يساوي(ف("code garden light quick eye pencil planet level stone"), ["codecode", "eyeeye", "gardengarden", "levellevel", "lightlight"], "حالة 5")
