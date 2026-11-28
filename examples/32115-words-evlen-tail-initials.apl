# مثال 32115 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter evlen, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32115-words-evlen-tail-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox fox cloud"), "", "حالة 2")
تأكد_يساوي(ف("loop garden river rocket planet"), "oaol", "حالة 3")
تأكد_يساوي(ف("lazy dog light garden radar window level"), "aai", "حالة 4")
تأكد_يساوي(ف("data night jumps data cloud dog eye forest purple"), "aaou", "حالة 5")
