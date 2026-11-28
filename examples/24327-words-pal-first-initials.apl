# مثال 24327 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter pal, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24327-words-pal-first-initials.apl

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
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "", "حالة 2")
تأكد_يساوي(ف("silver jumps light bridge noon ocean"), "n", "حالة 3")
تأكد_يساوي(ف("forest jumps kayak tent light summer window"), "k", "حالة 4")
تأكد_يساوي(ف("brown forest banana kayak winter lazy"), "k", "حالة 5")
