# مثال 28949 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة
# words filter uniq, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28949-words-uniq-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak kayak lazy"), "l", "حالة 2")
تأكد_يساوي(ف("eye star code level pencil code"), "scpc", "حالة 3")
تأكد_يساوي(ف("item the garden summer code silver tree banana"), "itgcs", "حالة 4")
تأكد_يساوي(ف("stone orange purple planet fox kayak purple kayak"), "sopf", "حالة 5")
