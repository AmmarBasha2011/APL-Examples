# مثال 44915 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عدد المختلف
# words filter evlen, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44915-words-evlen-same-distinct.apl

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
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star orange"), 2, "حالة 2")
تأكد_يساوي(ف("winter yellow garden fox pencil light"), 4, "حالة 3")
تأكد_يساوي(ف("winter lazy ocean orange planet winter tree"), 5, "حالة 4")
تأكد_يساوي(ف("quick moon banana the loop apple ocean jumps"), 3, "حالة 5")
