# مثال 31416 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع أقصر عنصر
# words filter nothe, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31416-words-nothe-upper-shortest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item kayak"), "ITEM", "حالة 2")
تأكد_يساوي(ف("stone yellow eye tent noon moon"), "EYE", "حالة 3")
تأكد_يساوي(ف("item moon river star cloud brown noon night"), "ITEM", "حالة 4")
تأكد_يساوي(ف("orange yellow loop winter brown tent"), "LOOP", "حالة 5")
