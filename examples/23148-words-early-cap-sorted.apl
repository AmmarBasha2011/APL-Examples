# مثال 23148 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter early, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23148-words-early-cap-sorted.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level night orange"), ["Level"], "حالة 2")
تأكد_يساوي(ف("winter the eye stone eye star"), ["Eye", "Eye"], "حالة 3")
تأكد_يساوي(ف("window garden bridge apple apple over river"), ["Apple", "Apple", "Bridge", "Garden"], "حالة 4")
تأكد_يساوي(ف("light purple pencil quick tree star cloud market"), ["Cloud", "Light"], "حالة 5")
