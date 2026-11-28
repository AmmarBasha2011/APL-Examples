# مثال 36706 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter evlen, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36706-words-evlen-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon tree night"), ["Moon", "Tree"], "حالة 2")
تأكد_يساوي(ف("garden cloud banana river yellow orange"), ["Banana", "Garden", "Orange", "Yellow"], "حالة 3")
تأكد_يساوي(ف("planet lazy item banana cloud"), ["Banana", "Item", "Lazy", "Planet"], "حالة 4")
تأكد_يساوي(ف("yellow market star planet quick item cloud"), ["Item", "Market", "Planet", "Star", "Yellow"], "حالة 5")
