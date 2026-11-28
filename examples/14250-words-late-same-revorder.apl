# مثال 14250 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عكس الترتيب
# words filter late, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14250-words-late-same-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), [], "حالة 2")
تأكد_يساوي(ف("summer stone rocket quick cloud summer"), ["summer", "quick", "rocket", "stone", "summer"], "حالة 3")
تأكد_يساوي(ف("yellow light star the the item jumps"), ["the", "the", "star", "yellow"], "حالة 4")
تأكد_يساوي(ف("eye level radar over tent radar"), ["radar", "tent", "over", "radar"], "حالة 5")
