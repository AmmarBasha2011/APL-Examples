# مثال 40654 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter manyv, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40654-words-manyv-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak apple loop"), ["p", "e", "k"], "حالة 2")
تأكد_يساوي(ف("forest market jumps silver light stone"), ["e", "r", "t", "t"], "حالة 3")
تأكد_يساوي(ف("tree kayak loop over brown tree light radar"), ["r", "e", "r", "p", "k", "e"], "حالة 4")
تأكد_يساوي(ف("the planet window orange pencil banana noon"), ["n", "a", "l", "e", "w", "t"], "حالة 5")
