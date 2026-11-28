# مثال 29957 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter short, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29957-words-short-cap-sorted.apl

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
    لو طول(w) < 6:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), ["Tent"], "حالة 2")
تأكد_يساوي(ف("lazy bridge apple night eye item"), ["Apple", "Eye", "Item", "Lazy", "Night"], "حالة 3")
تأكد_يساوي(ف("light purple fox code banana summer"), ["Code", "Fox", "Light"], "حالة 4")
تأكد_يساوي(ف("fox moon light data code planet river apple quick"), ["Apple", "Code", "Data", "Fox", "Light", "Moon", "Quick", "River"], "حالة 5")
