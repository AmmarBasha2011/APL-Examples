# مثال 7879 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7879-words-hasa-last-desc.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil"), [], "حالة 2")
تأكد_يساوي(ف("ocean winter market star"), ["t", "r", "n"], "حالة 3")
تأكد_يساوي(ف("quick night cloud banana orange market dog"), ["t", "e", "a"], "حالة 4")
تأكد_يساوي(ف("the level tent level kayak quick pencil"), ["k"], "حالة 5")
