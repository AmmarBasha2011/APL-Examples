# مثال 41352 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter late, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41352-words-late-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon the item"), ["eht", "noon"], "حالة 2")
تأكد_يساوي(ف("lazy purple summer tree"), ["eert", "elprup", "remmus"], "حالة 3")
تأكد_يساوي(ف("lazy orange orange winter yellow orange"), ["egnaro", "egnaro", "egnaro", "retniw", "wolley"], "حالة 4")
تأكد_يساوي(ف("apple light lazy kayak forest window"), ["wodniw"], "حالة 5")
