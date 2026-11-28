# مثال 33514 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أطول عنصر
# words filter nothe, map last, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33514-words-nothe-last-longest.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light river silver"), "t", "حالة 2")
تأكد_يساوي(ف("apple light rocket yellow orange"), "e", "حالة 3")
تأكد_يساوي(ف("level purple winter dog tree code"), "l", "حالة 4")
تأكد_يساوي(ف("orange dog moon ocean garden quick star apple jumps"), "e", "حالة 5")
