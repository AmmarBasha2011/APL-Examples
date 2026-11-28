# مثال 45572 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة
# words filter manyv, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45572-words-manyv-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market brown summer"), "ae", "حالة 2")
تأكد_يساوي(ف("radar river winter light fox"), "aee", "حالة 3")
تأكد_يساوي(ف("light forest river fox cloud"), "eec", "حالة 4")
تأكد_يساوي(ف("loop lazy window moon eye brown ocean"), "ldmea", "حالة 5")
