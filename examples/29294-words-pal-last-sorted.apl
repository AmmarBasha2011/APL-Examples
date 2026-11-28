# مثال 29294 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الترتيب الأبجدي
# words filter pal, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29294-words-pal-last-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak banana fox"), ["k"], "حالة 2")
تأكد_يساوي(ف("jumps bridge over window"), [], "حالة 3")
تأكد_يساوي(ف("ocean orange light tree pencil banana tent"), [], "حالة 4")
تأكد_يساوي(ف("dog garden loop radar window tree noon over"), ["n", "r"], "حالة 5")
