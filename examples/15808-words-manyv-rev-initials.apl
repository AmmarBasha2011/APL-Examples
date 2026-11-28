# مثال 15808 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter manyv, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15808-words-manyv-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow kayak"), "wk", "حالة 2")
تأكد_يساوي(ف("data garden radar data"), "anra", "حالة 3")
تأكد_يساوي(ف("yellow dog purple cloud orange forest star"), "wedet", "حالة 4")
تأكد_يساوي(ف("pencil jumps summer light dog kayak lazy star"), "lrk", "حالة 5")
