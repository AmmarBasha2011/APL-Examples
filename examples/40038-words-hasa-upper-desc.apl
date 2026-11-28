# مثال 40038 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter hasa, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40038-words-hasa-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("pencil market code data market"), ["MARKET", "MARKET", "DATA"], "حالة 3")
تأكد_يساوي(ف("bridge fox code winter night"), [], "حالة 4")
تأكد_يساوي(ف("orange list market loop apple the jumps lazy"), ["ORANGE", "MARKET", "LAZY", "APPLE"], "حالة 5")
