# مثال 32289 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع أطول عنصر
# words filter nothe, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32289-words-nothe-rev-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy banana light"), "ananab", "حالة 2")
تأكد_يساوي(ف("dog cloud over market bridge market"), "tekram", "حالة 3")
تأكد_يساوي(ف("tree brown the summer radar market"), "remmus", "حالة 4")
تأكد_يساوي(ف("bridge tent the light noon ocean light"), "egdirb", "حالة 5")
