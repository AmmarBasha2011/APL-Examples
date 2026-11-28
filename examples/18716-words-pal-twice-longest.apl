# مثال 18716 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع أطول عنصر
# words filter pal, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18716-words-pal-twice-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar stone market"), "radarradar", "حالة 2")
تأكد_يساوي(ف("summer moon eye bridge"), "eyeeye", "حالة 3")
تأكد_يساوي(ف("code tree river purple yellow"), "", "حالة 4")
تأكد_يساوي(ف("dog bridge market silver orange brown level level"), "levellevel", "حالة 5")
