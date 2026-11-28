# مثال 43747 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter hasa, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43747-words-hasa-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple market moon"), ["t"], "حالة 2")
تأكد_يساوي(ف("noon cloud stone window ocean"), ["n"], "حالة 3")
تأكد_يساوي(ف("level noon cloud stone fox loop moon cloud"), [], "حالة 4")
تأكد_يساوي(ف("forest radar level window star banana tree pencil fox"), ["a", "r", "r"], "حالة 5")
