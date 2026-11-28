# مثال 6526 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter evlen, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6526-words-evlen-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data dog planet"), 2, "حالة 2")
تأكد_يساوي(ف("banana silver tree dog over the"), 4, "حالة 3")
تأكد_يساوي(ف("planet light ocean stone code tent cloud eye"), 3, "حالة 4")
تأكد_يساوي(ف("bridge light loop over ocean light cloud summer"), 4, "حالة 5")
