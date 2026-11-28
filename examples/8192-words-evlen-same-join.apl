# مثال 8192 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة
# words filter evlen, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8192-words-evlen-same-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon window eye"), "moon window", "حالة 2")
تأكد_يساوي(ف("ocean tent ocean banana window"), "tent banana window", "حالة 3")
تأكد_يساوي(ف("rocket light dog purple jumps moon river orange"), "rocket purple moon orange", "حالة 4")
تأكد_يساوي(ف("river silver kayak cloud stone over data"), "silver over data", "حالة 5")
