# مثال 10819 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10819-words-evlen-upper-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest tree fox"), ["TREE", "FOREST"], "حالة 2")
تأكد_يساوي(ف("dog bridge radar jumps summer"), ["SUMMER", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("purple planet code jumps silver"), ["SILVER", "PURPLE", "PLANET", "CODE"], "حالة 4")
تأكد_يساوي(ف("yellow river star dog window garden river window purple"), ["YELLOW", "WINDOW", "WINDOW", "STAR", "PURPLE", "GARDEN"], "حالة 5")
