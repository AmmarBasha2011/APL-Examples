# مثال 8130 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع أقصر عنصر
# words filter nothe, map revup, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8130-words-nothe-revup-shortest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange"), "EGNARO", "حالة 2")
تأكد_يساوي(ف("star pencil list window fox"), "XOF", "حالة 3")
تأكد_يساوي(ف("stone code lazy orange item planet star cloud"), "EDOC", "حالة 4")
تأكد_يساوي(ف("eye winter jumps forest eye night radar level jumps"), "EYE", "حالة 5")
