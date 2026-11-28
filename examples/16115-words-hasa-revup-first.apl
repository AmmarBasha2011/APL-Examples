# مثال 16115 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر
# words filter hasa, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16115-words-hasa-revup-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone night"), "", "حالة 2")
تأكد_يساوي(ف("brown stone apple the stone"), "ELPPA", "حالة 3")
تأكد_يساوي(ف("ocean code silver garden planet silver planet"), "NAECO", "حالة 4")
تأكد_يساوي(ف("brown code cloud code tent noon the night radar"), "RADAR", "حالة 5")
