# مثال 25197 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter hasa, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25197-words-hasa-same-revorder.apl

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
    لو "a" في w:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level list fox"), [], "حالة 2")
تأكد_يساوي(ف("orange silver light cloud"), ["orange"], "حالة 3")
تأكد_يساوي(ف("kayak loop cloud cloud cloud"), ["kayak"], "حالة 4")
تأكد_يساوي(ف("rocket tree planet market jumps planet"), ["planet", "market", "planet"], "حالة 5")
