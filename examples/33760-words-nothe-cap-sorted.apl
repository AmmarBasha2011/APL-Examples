# مثال 33760 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter nothe, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33760-words-nothe-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone winter"), ["Stone", "Winter"], "حالة 2")
تأكد_يساوي(ف("apple window loop dog purple"), ["Apple", "Dog", "Loop", "Purple", "Window"], "حالة 3")
تأكد_يساوي(ف("over star garden loop brown purple"), ["Brown", "Garden", "Loop", "Over", "Purple", "Star"], "حالة 4")
تأكد_يساوي(ف("over noon loop apple lazy stone purple eye"), ["Apple", "Eye", "Lazy", "Loop", "Noon", "Over", "Purple", "Stone"], "حالة 5")
