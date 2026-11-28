# مثال 48628 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع أول عنصر
# words filter pal, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48628-words-pal-twice-first.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar the"), "radarradar", "حالة 2")
تأكد_يساوي(ف("radar cloud moon dog light winter"), "radarradar", "حالة 3")
تأكد_يساوي(ف("rocket radar noon tent apple noon"), "radarradar", "حالة 4")
تأكد_يساوي(ف("light kayak lazy pencil banana moon stone forest"), "kayakkayak", "حالة 5")
