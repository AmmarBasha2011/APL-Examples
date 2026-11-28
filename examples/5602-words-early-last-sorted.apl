# مثال 5602 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter early, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5602-words-early-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over light"), ["t"], "حالة 2")
تأكد_يساوي(ف("tent light planet data"), ["a", "t"], "حالة 3")
تأكد_يساوي(ف("fox market the window apple summer"), ["e", "x"], "حالة 4")
تأكد_يساوي(ف("quick loop banana brown over cloud orange tree"), ["a", "d", "n", "p"], "حالة 5")
