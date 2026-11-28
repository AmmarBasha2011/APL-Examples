# مثال 32551 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter evlen, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32551-words-evlen-upper-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon pencil"), "MP", "حالة 2")
تأكد_يساوي(ف("moon purple apple jumps window code"), "MPWC", "حالة 3")
تأكد_يساوي(ف("apple eye list noon fox river garden"), "LNG", "حالة 4")
تأكد_يساوي(ف("cloud rocket data noon kayak item summer over"), "RDNISO", "حالة 5")
