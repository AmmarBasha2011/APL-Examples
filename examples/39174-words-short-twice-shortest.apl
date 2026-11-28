# مثال 39174 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع أقصر عنصر
# words filter short, map twice, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39174-words-short-twice-shortest.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "listlist", "حالة 2")
تأكد_يساوي(ف("lazy lazy apple over"), "lazylazy", "حالة 3")
تأكد_يساوي(ف("rocket level apple star brown river over market"), "starstar", "حالة 4")
تأكد_يساوي(ف("cloud silver window lazy silver eye tree dog level"), "eyeeye", "حالة 5")
