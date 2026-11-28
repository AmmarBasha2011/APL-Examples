# مثال 30323 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق طول الكلمة كنص، ونطلع أول عنصر
# words filter manyv, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30323-words-manyv-len-first.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "6", "حالة 2")
تأكد_يساوي(ف("night tree over ocean cloud"), "4", "حالة 3")
تأكد_يساوي(ف("planet garden level winter the stone noon yellow"), "6", "حالة 4")
تأكد_يساوي(ف("yellow silver night forest stone kayak yellow brown summer"), "6", "حالة 5")
