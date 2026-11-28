# مثال 34501 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة
# words filter uniq, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34501-words-uniq-len-initials.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter cloud over"), "654", "حالة 2")
تأكد_يساوي(ف("orange fox orange quick market river"), "63656", "حالة 3")
تأكد_يساوي(ف("banana tent silver planet banana data brown"), "665", "حالة 4")
تأكد_يساوي(ف("data kayak river dog quick jumps yellow"), "355", "حالة 5")
