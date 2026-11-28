# مثال 25308 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter uniq, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25308-words-uniq-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over tent"), ["over"], "حالة 2")
تأكد_يساوي(ف("winter forest eye jumps"), ["jumps", "forest", "winter"], "حالة 3")
تأكد_يساوي(ف("data kayak light code forest brown river pencil"), ["pencil", "brown", "forest", "code", "light"], "حالة 4")
تأكد_يساوي(ف("silver radar noon cloud quick level banana"), ["quick", "cloud", "silver"], "حالة 5")
