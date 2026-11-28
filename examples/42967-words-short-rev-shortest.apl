# مثال 42967 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع أقصر عنصر
# words filter short, map rev, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42967-words-short-rev-shortest.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple winter"), "elppa", "حالة 2")
تأكد_يساوي(ف("orange pencil jumps the jumps"), "eht", "حالة 3")
تأكد_يساوي(ف("winter list dog pencil night planet brown yellow"), "god", "حالة 4")
تأكد_يساوي(ف("quick loop moon fox river moon loop"), "xof", "حالة 5")
