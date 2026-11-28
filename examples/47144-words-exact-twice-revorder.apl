# مثال 47144 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter exact, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47144-words-exact-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("bridge star orange silver yellow"), ["yellowyellow", "silversilver", "orangeorange", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("loop moon lazy moon rocket window"), ["windowwindow", "rocketrocket"], "حالة 4")
تأكد_يساوي(ف("quick ocean lazy apple stone cloud"), [], "حالة 5")
