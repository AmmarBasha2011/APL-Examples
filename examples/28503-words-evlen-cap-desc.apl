# مثال 28503 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28503-words-evlen-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange winter forest"), ["Winter", "Orange", "Forest"], "حالة 2")
تأكد_يساوي(ف("jumps silver fox summer summer apple"), ["Summer", "Summer", "Silver"], "حالة 3")
تأكد_يساوي(ف("planet list forest summer noon purple"), ["Summer", "Purple", "Planet", "Noon", "List", "Forest"], "حالة 4")
تأكد_يساوي(ف("night planet brown light list loop loop"), ["Planet", "Loop", "Loop", "List"], "حالة 5")
