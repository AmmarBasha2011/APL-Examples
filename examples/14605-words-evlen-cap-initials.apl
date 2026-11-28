# مثال 14605 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الحروف الأولى مدموجة
# words filter evlen, map cap, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14605-words-evlen-cap-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone forest"), "F", "حالة 2")
تأكد_يساوي(ف("bridge moon apple river jumps fox"), "BM", "حالة 3")
تأكد_يساوي(ف("star stone tent eye window over noon lazy"), "STWONL", "حالة 4")
تأكد_يساوي(ف("star quick cloud quick garden night tree"), "SGT", "حالة 5")
