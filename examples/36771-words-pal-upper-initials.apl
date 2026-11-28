# مثال 36771 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter pal, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36771-words-pal-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night yellow cloud"), "", "حالة 2")
تأكد_يساوي(ف("river data silver ocean radar"), "R", "حالة 3")
تأكد_يساوي(ف("light jumps pencil the market river"), "", "حالة 4")
تأكد_يساوي(ف("level radar over silver loop market level rocket"), "LRL", "حالة 5")
