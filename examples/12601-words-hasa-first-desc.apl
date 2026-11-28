# مثال 12601 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12601-words-hasa-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow cloud"), [], "حالة 2")
تأكد_يساوي(ف("window fox cloud bridge item"), [], "حالة 3")
تأكد_يساوي(ف("garden bridge fox silver tent list pencil moon"), ["g"], "حالة 4")
تأكد_يساوي(ف("fox market star window noon kayak jumps market"), ["s", "m", "m", "k"], "حالة 5")
