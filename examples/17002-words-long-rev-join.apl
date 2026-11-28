# مثال 17002 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter long, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17002-words-long-rev-join.apl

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
    لو طول(w) > 4:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "thgin", "حالة 2")
تأكد_يساوي(ف("star data market yellow"), "tekram wolley", "حالة 3")
تأكد_يساوي(ف("stone level orange night planet"), "enots level egnaro thgin tenalp", "حالة 4")
تأكد_يساوي(ف("moon tent kayak code light jumps"), "kayak thgil spmuj", "حالة 5")
