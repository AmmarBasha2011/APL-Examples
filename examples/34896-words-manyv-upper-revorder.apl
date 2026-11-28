# مثال 34896 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter manyv, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34896-words-manyv-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow ocean"), ["OCEAN", "YELLOW"], "حالة 2")
تأكد_يساوي(ف("lazy fox lazy noon level"), ["LEVEL", "NOON"], "حالة 3")
تأكد_يساوي(ف("the list the lazy window ocean cloud"), ["CLOUD", "OCEAN", "WINDOW"], "حالة 4")
تأكد_يساوي(ف("fox moon fox pencil orange noon code jumps"), ["CODE", "NOON", "ORANGE", "PENCIL", "MOON"], "حالة 5")
