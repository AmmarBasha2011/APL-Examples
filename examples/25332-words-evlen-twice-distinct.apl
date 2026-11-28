# مثال 25332 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عدد المختلف
# words filter evlen, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25332-words-evlen-twice-distinct.apl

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
      r.أضف(w + w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon"), 1, "حالة 2")
تأكد_يساوي(ف("code over forest jumps code"), 3, "حالة 3")
تأكد_يساوي(ف("stone night cloud loop fox jumps kayak"), 1, "حالة 4")
تأكد_يساوي(ف("data night light banana market level quick rocket"), 4, "حالة 5")
