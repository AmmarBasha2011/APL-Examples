# مثال 28899 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter nothe, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28899-words-nothe-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon river"), ["River", "Noon"], "حالة 2")
تأكد_يساوي(ف("noon dog summer summer summer over"), ["Over", "Summer", "Summer", "Summer", "Dog", "Noon"], "حالة 3")
تأكد_يساوي(ف("light stone purple the radar rocket"), ["Rocket", "Radar", "Purple", "Stone", "Light"], "حالة 4")
تأكد_يساوي(ف("apple the eye yellow banana orange"), ["Orange", "Banana", "Yellow", "Eye", "Apple"], "حالة 5")
