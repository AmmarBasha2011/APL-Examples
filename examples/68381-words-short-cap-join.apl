# مثال 68381 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter short, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/68381-words-short-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver garden"), "", "حالة 2")
تأكد_يساوي(ف("kayak night market star apple"), "Kayak Night Star Apple", "حالة 3")
تأكد_يساوي(ف("item jumps noon garden brown"), "Item Jumps Noon Brown", "حالة 4")
تأكد_يساوي(ف("garden cloud kayak star bridge brown cloud"), "Cloud Kayak Star Brown Cloud", "حالة 5")
