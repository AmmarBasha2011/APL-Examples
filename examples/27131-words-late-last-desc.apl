# مثال 27131 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter late, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27131-words-late-last-desc.apl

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
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar fox"), ["r"], "حالة 2")
تأكد_يساوي(ف("code data jumps list planet star"), ["t", "r"], "حالة 3")
تأكد_يساوي(ف("market eye summer code apple code"), ["t", "r"], "حالة 4")
تأكد_يساوي(ف("dog tree list jumps ocean fox dog cloud forest"), ["n", "e"], "حالة 5")
