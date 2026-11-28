# مثال 5491 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع عكس الترتيب
# words filter evlen, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5491-words-evlen-rev-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox item lazy"), ["yzal", "meti"], "حالة 2")
تأكد_يساوي(ف("banana apple pencil stone cloud"), ["licnep", "ananab"], "حالة 3")
تأكد_يساوي(ف("kayak eye pencil dog bridge data"), ["atad", "egdirb", "licnep"], "حالة 4")
تأكد_يساوي(ف("winter night river item moon rocket over apple fox"), ["revo", "tekcor", "noom", "meti", "retniw"], "حالة 5")
