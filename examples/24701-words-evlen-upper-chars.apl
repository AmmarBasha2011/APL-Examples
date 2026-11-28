# مثال 24701 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter evlen, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24701-words-evlen-upper-chars.apl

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
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter purple star"), 16, "حالة 2")
تأكد_يساوي(ف("code data planet rocket garden the"), 26, "حالة 3")
تأكد_يساوي(ف("code over eye the forest bridge"), 20, "حالة 4")
تأكد_يساوي(ف("level dog river dog star apple bridge moon"), 14, "حالة 5")
