# مثال 27422 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter long, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27422-words-long-twice-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown river"), ["riverriver", "brownbrown"], "حالة 2")
تأكد_يساوي(ف("bridge stone star dog noon loop"), ["looploop", "noonnoon", "starstar", "stonestone", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("lazy data purple level lazy"), ["lazylazy", "levellevel", "purplepurple", "datadata", "lazylazy"], "حالة 4")
تأكد_يساوي(ف("radar banana bridge summer tent kayak"), ["kayakkayak", "tenttent", "summersummer", "bridgebridge", "bananabanana", "radarradar"], "حالة 5")
