# مثال 32527 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter exact, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32527-words-exact-twice-join.apl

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
    لو طول(w) == 3:
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level silver over"), "", "حالة 2")
تأكد_يساوي(ف("level fox window orange list dog"), "foxfox dogdog", "حالة 3")
تأكد_يساوي(ف("the yellow yellow the river radar purple lazy"), "thethe thethe", "حالة 4")
تأكد_يساوي(ف("tent the window stone star code winter rocket kayak"), "thethe", "حالة 5")
