# مثال 8368 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة
# words filter manyv, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8368-words-manyv-upper-initials.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window winter"), "WW", "حالة 2")
تأكد_يساوي(ف("yellow level the cloud winter garden"), "YLCWG", "حالة 3")
تأكد_يساوي(ف("loop light dog bridge planet quick fox winter"), "LBPQW", "حالة 4")
تأكد_يساوي(ف("winter loop over rocket moon silver kayak winter loop"), "WLORMSKWL", "حالة 5")
