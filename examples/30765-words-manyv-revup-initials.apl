# مثال 30765 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة
# words filter manyv, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30765-words-manyv-revup-initials.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana bridge over"), "AER", "حالة 2")
تأكد_يساوي(ف("rocket ocean code bridge light"), "TNEE", "حالة 3")
تأكد_يساوي(ف("night garden forest code rocket item"), "NTETM", "حالة 4")
تأكد_يساوي(ف("loop lazy dog cloud item item yellow moon night"), "PDMMWN", "حالة 5")
