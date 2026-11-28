# مثال 43089 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter evlen, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43089-words-evlen-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter"), "r", "حالة 2")
تأكد_يساوي(ف("list loop jumps level"), "tp", "حالة 3")
تأكد_يساوي(ف("data jumps forest light list bridge planet item"), "attetm", "حالة 4")
تأكد_يساوي(ف("data rocket cloud summer item banana"), "atrma", "حالة 5")
