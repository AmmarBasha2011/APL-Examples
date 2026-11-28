# مثال 41884 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الحرف الأول كبير، ونطلع عدد المختلف
# words filter exact, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41884-words-exact-cap-distinct.apl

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
    لو طول(w) == 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud data eye"), 1, "حالة 2")
تأكد_يساوي(ف("stone river planet window summer"), 2, "حالة 3")
تأكد_يساوي(ف("level cloud market summer market apple stone"), 4, "حالة 4")
تأكد_يساوي(ف("cloud over winter over quick item brown window"), 3, "حالة 5")
