# مثال 17610 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17610-words-hasa-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest"), [], "حالة 2")
تأكد_يساوي(ف("level bridge rocket cloud cloud summer"), [], "حالة 3")
تأكد_يساوي(ف("brown planet moon light market"), ["*planet*", "*market*"], "حالة 4")
تأكد_يساوي(ف("item light forest jumps the apple stone eye banana"), ["*banana*", "*apple*"], "حالة 5")
