# مثال 41217 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter exact, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41217-words-exact-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data river pencil"), ["RIVER"], "حالة 2")
تأكد_يساوي(ف("purple bridge summer tree"), [], "حالة 3")
تأكد_يساوي(ف("orange light ocean river stone"), ["STONE", "RIVER", "OCEAN", "LIGHT"], "حالة 4")
تأكد_يساوي(ف("dog purple apple orange moon silver"), ["APPLE"], "حالة 5")
