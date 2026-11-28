# مثال 44196 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter late, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44196-words-late-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star moon"), "moonmoon", "حالة 2")
تأكد_يساوي(ف("loop tree kayak moon planet"), "planetplanet", "حالة 3")
تأكد_يساوي(ف("noon ocean fox noon yellow"), "yellowyellow", "حالة 4")
تأكد_يساوي(ف("forest noon kayak jumps code tree level window yellow"), "yellowyellow", "حالة 5")
