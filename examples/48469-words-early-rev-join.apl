# مثال 48469 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter early, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48469-words-early-rev-join.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "elppa", "حالة 2")
تأكد_يساوي(ف("banana noon river eye forest dog"), "ananab eye tserof god", "حالة 3")
تأكد_يساوي(ف("stone apple summer garden dog night dog"), "elppa nedrag god god", "حالة 4")
تأكد_يساوي(ف("ocean pencil winter radar over night planet radar market"), "", "حالة 5")
