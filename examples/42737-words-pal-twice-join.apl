# مثال 42737 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter pal, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42737-words-pal-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "", "حالة 2")
تأكد_يساوي(ف("cloud pencil lazy rocket kayak"), "kayakkayak", "حالة 3")
تأكد_يساوي(ف("market radar data star yellow"), "radarradar", "حالة 4")
تأكد_يساوي(ف("apple dog radar eye banana bridge dog"), "radarradar eyeeye", "حالة 5")
