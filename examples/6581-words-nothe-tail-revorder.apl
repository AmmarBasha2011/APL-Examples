# مثال 6581 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter nothe, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6581-words-nothe-tail-revorder.apl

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
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver"), ["ilver"], "حالة 2")
تأكد_يساوي(ف("fox quick loop quick winter"), ["inter", "uick", "oop", "uick", "ox"], "حالة 3")
تأكد_يساوي(ف("lazy winter tree eye forest"), ["orest", "ye", "ree", "inter", "azy"], "حالة 4")
تأكد_يساوي(ف("kayak night tree planet banana level dog"), ["og", "evel", "anana", "lanet", "ree", "ight", "ayak"], "حالة 5")
