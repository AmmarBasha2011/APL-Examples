# مثال 36144 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter exact, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36144-words-exact-twice-last.apl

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
    لو طول(w) == 6:
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone"), "", "حالة 2")
تأكد_يساوي(ف("radar stone orange rocket river noon"), "rocketrocket", "حالة 3")
تأكد_يساوي(ف("apple tree market over river market"), "marketmarket", "حالة 4")
تأكد_يساوي(ف("forest yellow silver brown rocket dog rocket market purple"), "purplepurple", "حالة 5")
