# مثال 9871 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة
# words filter evlen, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9871-words-evlen-revup-initials.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye"), "", "حالة 2")
تأكد_يساوي(ف("stone bridge tent item ocean"), "ETM", "حالة 3")
تأكد_يساوي(ف("brown noon star banana bridge planet purple noon"), "NRAETEN", "حالة 4")
تأكد_يساوي(ف("quick lazy tree star garden banana over ocean"), "YERNAR", "حالة 5")
