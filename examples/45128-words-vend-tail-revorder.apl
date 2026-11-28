# مثال 45128 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter vend, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45128-words-vend-tail-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light"), [], "حالة 2")
تأكد_يساوي(ف("jumps bridge pencil moon star tent"), ["ridge"], "حالة 3")
تأكد_يساوي(ف("orange market tent noon winter data ocean"), ["ata", "range"], "حالة 4")
تأكد_يساوي(ف("code forest planet stone eye planet window"), ["ye", "tone", "ode"], "حالة 5")
