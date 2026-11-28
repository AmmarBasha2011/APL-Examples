# مثال 37353 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر
# words filter short, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37353-words-short-revup-last.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list the noon"), "EHT", "حالة 2")
تأكد_يساوي(ف("winter code over forest rocket"), "", "حالة 3")
تأكد_يساوي(ف("silver forest river fox planet tent item"), "XOF", "حالة 4")
تأكد_يساوي(ف("pencil dog rocket night stone rocket kayak jumps"), "GOD", "حالة 5")
