# مثال 28951 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع أول عنصر
# words filter evlen, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28951-words-evlen-tag-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list"), "l4", "حالة 2")
تأكد_يساوي(ف("brown forest silver window"), "f6", "حالة 3")
تأكد_يساوي(ف("forest yellow tree over the tent moon star"), "f6", "حالة 4")
تأكد_يساوي(ف("summer dog light bridge data star market moon yellow"), "s6", "حالة 5")
