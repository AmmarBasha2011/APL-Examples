# مثال 48501 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي
# words filter evlen, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48501-words-evlen-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange river brown"), ["o"], "حالة 2")
تأكد_يساوي(ف("item brown river lazy tree"), ["t", "l", "i"], "حالة 3")
تأكد_يساوي(ف("code brown orange jumps rocket"), ["r", "o", "c"], "حالة 4")
تأكد_يساوي(ف("banana tent fox light kayak tree data quick eye"), ["t", "t", "d", "b"], "حالة 5")
