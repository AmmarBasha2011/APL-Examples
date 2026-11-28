# مثال 7292 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر
# words filter long, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/7292-words-long-revup-longest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox summer orange"), "REMMUS", "حالة 2")
تأكد_يساوي(ف("garden brown brown light banana"), "NEDRAG", "حالة 3")
تأكد_يساوي(ف("dog stone kayak yellow light planet star orange"), "WOLLEY", "حالة 4")
تأكد_يساوي(ف("night tree cloud banana silver purple quick"), "ANANAB", "حالة 5")
