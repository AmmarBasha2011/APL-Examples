# مثال 11324 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter evlen, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11324-words-evlen-rev-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the quick dog"), "", "حالة 2")
تأكد_يساوي(ف("tent stone list lazy"), "tnet tsil yzal", "حالة 3")
تأكد_يساوي(ف("night forest apple radar eye star"), "tserof rats", "حالة 4")
تأكد_يساوي(ف("summer silver banana yellow night jumps market eye quick"), "remmus revlis ananab wolley tekram", "حالة 5")
