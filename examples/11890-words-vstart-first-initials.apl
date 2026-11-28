# مثال 11890 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter vstart, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11890-words-vstart-first-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple light planet"), "a", "حالة 2")
تأكد_يساوي(ف("rocket noon silver orange"), "o", "حالة 3")
تأكد_يساوي(ف("kayak radar apple banana data apple tree"), "aa", "حالة 4")
تأكد_يساوي(ف("cloud item summer bridge star level"), "i", "حالة 5")
