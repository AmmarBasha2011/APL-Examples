# مثال 11802 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11802-words-hasa-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), [], "حالة 2")
تأكد_يساوي(ف("purple list list jumps stone"), [], "حالة 3")
تأكد_يساوي(ف("fox quick pencil bridge summer winter ocean noon"), ["oceanocean"], "حالة 4")
تأكد_يساوي(ف("forest dog the yellow market window forest purple"), ["marketmarket"], "حالة 5")
