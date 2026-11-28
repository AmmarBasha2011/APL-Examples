# مثال 21239 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter late, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21239-words-late-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), [], "حالة 2")
تأكد_يساوي(ف("tent dog level code code"), ["tnet"], "حالة 3")
تأكد_يساوي(ف("bridge over planet pencil loop pencil garden"), ["licnep", "licnep", "tenalp", "revo"], "حالة 4")
تأكد_يساوي(ف("silver garden pencil window stone apple bridge brown data"), ["enots", "wodniw", "licnep", "revlis"], "حالة 5")
