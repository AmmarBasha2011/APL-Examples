# مثال 17388 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة
# words filter vend, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17388-words-vend-revup-initials.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "E", "حالة 2")
تأكد_يساوي(ف("item dog orange star purple yellow"), "EE", "حالة 3")
تأكد_يساوي(ف("jumps loop ocean moon rocket star night garden"), "", "حالة 4")
تأكد_يساوي(ف("ocean orange code banana banana the cloud garden"), "EEAAE", "حالة 5")
