# مثال 24618 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع مجموع الأطوال
# words filter evlen, map tail, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24618-words-evlen-tail-chars.apl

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
      r.أضف(w[1:])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level"), 0, "حالة 2")
تأكد_يساوي(ف("bridge light list list"), 11, "حالة 3")
تأكد_يساوي(ف("star quick ocean lazy night dog star level"), 9, "حالة 4")
تأكد_يساوي(ف("winter quick silver kayak orange winter item yellow"), 28, "حالة 5")
