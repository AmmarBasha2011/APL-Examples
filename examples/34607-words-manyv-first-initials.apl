# مثال 34607 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الحروف الأولى مدموجة
# words filter manyv, map first, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34607-words-manyv-first-initials.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple jumps winter"), "aw", "حالة 2")
تأكد_يساوي(ف("list code data bridge brown level"), "cdbl", "حالة 3")
تأكد_يساوي(ف("data lazy winter lazy banana radar star pencil"), "dwbrp", "حالة 4")
تأكد_يساوي(ف("forest yellow jumps apple fox tent"), "fya", "حالة 5")
