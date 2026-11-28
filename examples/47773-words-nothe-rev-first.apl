# مثال 47773 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أول عنصر
# words filter nothe, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47773-words-nothe-rev-first.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog"), "god", "حالة 2")
تأكد_يساوي(ف("ocean radar level apple brown"), "naeco", "حالة 3")
تأكد_يساوي(ف("the kayak level stone banana stone pencil"), "kayak", "حالة 4")
تأكد_يساوي(ف("rocket radar jumps list dog window tree over"), "tekcor", "حالة 5")
