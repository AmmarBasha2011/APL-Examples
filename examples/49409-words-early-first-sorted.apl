# مثال 49409 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter early, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49409-words-early-first-sorted.apl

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
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana noon"), ["b"], "حالة 2")
تأكد_يساوي(ف("the star light dog"), ["d", "l"], "حالة 3")
تأكد_يساوي(ف("the winter yellow night kayak apple forest"), ["a", "f", "k"], "حالة 4")
تأكد_يساوي(ف("tent dog rocket over purple stone banana forest tree"), ["b", "d", "f"], "حالة 5")
