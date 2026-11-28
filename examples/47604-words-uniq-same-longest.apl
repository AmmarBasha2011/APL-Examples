# مثال 47604 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع أطول عنصر
# words filter uniq, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47604-words-uniq-same-longest.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code light"), "light", "حالة 2")
تأكد_يساوي(ف("tent forest window purple loop night"), "forest", "حالة 3")
تأكد_يساوي(ف("noon winter noon summer quick river"), "winter", "حالة 4")
تأكد_يساوي(ف("stone fox star lazy bridge purple planet banana forest"), "bridge", "حالة 5")
