# مثال 28807 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع آخر عنصر
# words filter late, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28807-words-late-cap-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket orange market"), "Market", "حالة 2")
تأكد_يساوي(ف("tree the ocean river rocket fox"), "Rocket", "حالة 3")
تأكد_يساوي(ف("winter bridge rocket cloud winter apple"), "Winter", "حالة 4")
تأكد_يساوي(ف("pencil tree market lazy over purple"), "Purple", "حالة 5")
