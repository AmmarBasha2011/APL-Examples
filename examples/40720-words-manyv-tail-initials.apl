# مثال 40720 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة
# words filter manyv, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40720-words-manyv-tail-initials.apl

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
      r.أضف(w[1:])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple"), "u", "حالة 2")
تأكد_يساوي(ف("eye cloud night market cloud stone"), "ylalt", "حالة 3")
تأكد_يساوي(ف("cloud radar apple dog eye cloud"), "lapyl", "حالة 4")
تأكد_يساوي(ف("river cloud item night market forest pencil loop"), "iltaoeo", "حالة 5")
