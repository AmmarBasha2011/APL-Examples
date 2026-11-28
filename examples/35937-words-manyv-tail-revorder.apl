# مثال 35937 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter manyv, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35937-words-manyv-tail-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud over radar"), ["adar", "ver", "loud"], "حالة 2")
تأكد_يساوي(ف("quick planet lazy orange item window"), ["indow", "tem", "range", "lanet", "uick"], "حالة 3")
تأكد_يساوي(ف("purple dog stone window bridge garden"), ["arden", "ridge", "indow", "tone", "urple"], "حالة 4")
تأكد_يساوي(ف("cloud light over yellow cloud orange winter star tent"), ["inter", "range", "loud", "ellow", "ver", "loud"], "حالة 5")
