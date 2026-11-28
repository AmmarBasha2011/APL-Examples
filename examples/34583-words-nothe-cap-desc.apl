# مثال 34583 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي
# words filter nothe, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34583-words-nothe-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden bridge kayak"), ["Kayak", "Garden", "Bridge"], "حالة 2")
تأكد_يساوي(ف("silver code brown night dog"), ["Silver", "Night", "Dog", "Code", "Brown"], "حالة 3")
تأكد_يساوي(ف("rocket brown item item eye code"), ["Rocket", "Item", "Item", "Eye", "Code", "Brown"], "حالة 4")
تأكد_يساوي(ف("yellow level kayak list winter silver apple light"), ["Yellow", "Winter", "Silver", "List", "Light", "Level", "Kayak", "Apple"], "حالة 5")
