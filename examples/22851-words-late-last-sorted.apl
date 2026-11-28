# مثال 22851 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter late, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22851-words-late-last-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone the brown"), ["e", "e"], "حالة 2")
تأكد_يساوي(ف("over pencil market fox"), ["l", "r", "t"], "حالة 3")
تأكد_يساوي(ف("tent banana winter rocket purple brown"), ["e", "r", "t", "t"], "حالة 4")
تأكد_يساوي(ف("loop light banana loop noon silver loop noon"), ["n", "n", "r"], "حالة 5")
