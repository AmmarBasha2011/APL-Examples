# مثال 20022 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع مجموع الأطوال
# words filter evlen, map cap, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/20022-words-evlen-cap-chars.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the jumps"), 0, "حالة 2")
تأكد_يساوي(ف("rocket noon purple banana"), 22, "حالة 3")
تأكد_يساوي(ف("stone forest eye list stone data light market"), 20, "حالة 4")
تأكد_يساوي(ف("rocket market yellow cloud forest item noon radar"), 32, "حالة 5")
