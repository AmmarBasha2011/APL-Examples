# مثال 43491 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أقصر عنصر
# words filter nothe, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43491-words-nothe-twice-shortest.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window radar"), "radarradar", "حالة 2")
تأكد_يساوي(ف("eye radar ocean pencil"), "eyeeye", "حالة 3")
تأكد_يساوي(ف("item data cloud tree purple"), "itemitem", "حالة 4")
تأكد_يساوي(ف("eye dog fox kayak pencil rocket"), "eyeeye", "حالة 5")
