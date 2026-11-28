# مثال 27532 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter vend, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27532-words-vend-same-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple the rocket"), ["the", "purple"], "حالة 2")
تأكد_يساوي(ف("star radar star brown over"), [], "حالة 3")
تأكد_يساوي(ف("banana radar dog ocean purple data kayak moon"), ["data", "purple", "banana"], "حالة 4")
تأكد_يساوي(ف("list tent light loop dog fox pencil"), [], "حالة 5")
