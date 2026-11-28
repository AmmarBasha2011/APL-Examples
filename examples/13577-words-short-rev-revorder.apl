# مثال 13577 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter short, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13577-words-short-rev-revorder.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), [], "حالة 2")
تأكد_يساوي(ف("ocean fox market jumps"), ["xof"], "حالة 3")
تأكد_يساوي(ف("the code light item summer eye jumps radar"), ["eye", "eht"], "حالة 4")
تأكد_يساوي(ف("purple ocean stone forest window item list level"), [], "حالة 5")
