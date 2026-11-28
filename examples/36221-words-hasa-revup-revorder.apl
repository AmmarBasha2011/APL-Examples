# مثال 36221 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب
# words filter hasa, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36221-words-hasa-revup-revorder.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market purple item"), ["TEKRAM"], "حالة 2")
تأكد_يساوي(ف("loop garden radar ocean forest lazy"), ["YZAL", "NAECO", "RADAR", "NEDRAG"], "حالة 3")
تأكد_يساوي(ف("over bridge code dog apple noon banana"), ["ANANAB", "ELPPA"], "حالة 4")
تأكد_يساوي(ف("data night night stone window quick noon"), ["ATAD"], "حالة 5")
