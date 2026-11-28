# مثال 18571 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map len, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18571-words-hasa-len-desc.apl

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
      r.أضف(str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog jumps jumps"), [], "حالة 2")
تأكد_يساوي(ف("light noon pencil stone tree radar"), ["5"], "حالة 3")
تأكد_يساوي(ف("bridge orange banana winter silver"), ["6", "6"], "حالة 4")
تأكد_يساوي(ف("tree radar over apple apple window apple moon"), ["5", "5", "5", "5"], "حالة 5")
