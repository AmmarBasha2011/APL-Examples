# مثال 48830 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48830-words-nothe-upper-desc.apl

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
    لو w != "the":
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level"), ["LEVEL"], "حالة 2")
تأكد_يساوي(ف("list orange planet data dog"), ["PLANET", "ORANGE", "LIST", "DOG", "DATA"], "حالة 3")
تأكد_يساوي(ف("radar moon river bridge loop pencil summer night"), ["SUMMER", "RIVER", "RADAR", "PENCIL", "NIGHT", "MOON", "LOOP", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("market radar market light night river level purple moon"), ["RIVER", "RADAR", "PURPLE", "NIGHT", "MOON", "MARKET", "MARKET", "LIGHT", "LEVEL"], "حالة 5")
