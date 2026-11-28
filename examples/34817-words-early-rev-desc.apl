# مثال 34817 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter early, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34817-words-early-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over"), [], "حالة 2")
تأكد_يساوي(ف("summer fox rocket bridge"), ["xof", "egdirb"], "حالة 3")
تأكد_يساوي(ف("noon radar ocean summer star lazy ocean yellow"), ["yzal"], "حالة 4")
تأكد_يساوي(ف("fox window over night tent list"), ["xof", "tsil"], "حالة 5")
