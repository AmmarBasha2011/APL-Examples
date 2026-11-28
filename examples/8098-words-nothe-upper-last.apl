# مثال 8098 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter nothe, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8098-words-nothe-upper-last.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window kayak kayak"), "KAYAK", "حالة 2")
تأكد_يساوي(ف("market ocean star data radar moon"), "MOON", "حالة 3")
تأكد_يساوي(ف("noon market ocean noon rocket item list"), "LIST", "حالة 4")
تأكد_يساوي(ف("forest tree moon planet tree market lazy tree"), "TREE", "حالة 5")
