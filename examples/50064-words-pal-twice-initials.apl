# مثال 50064 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter pal, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/50064-words-pal-twice-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree list"), "", "حالة 2")
تأكد_يساوي(ف("rocket kayak light lazy the brown"), "k", "حالة 3")
تأكد_يساوي(ف("fox eye stone over loop fox lazy"), "e", "حالة 4")
تأكد_يساوي(ف("item garden code river silver yellow winter"), "", "حالة 5")
