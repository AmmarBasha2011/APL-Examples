# مثال 41552 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter late, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41552-words-late-cap-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), [], "حالة 2")
تأكد_يساوي(ف("data noon apple winter"), ["Winter", "Noon"], "حالة 3")
تأكد_يساوي(ف("banana tree moon noon bridge star loop ocean"), ["Ocean", "Star", "Noon", "Moon", "Tree"], "حالة 4")
تأكد_يساوي(ف("level summer stone yellow rocket loop the market level"), ["Market", "The", "Rocket", "Yellow", "Stone", "Summer"], "حالة 5")
