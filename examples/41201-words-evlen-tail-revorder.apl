# مثال 41201 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب
# words filter evlen, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41201-words-evlen-tail-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud fox ocean"), [], "حالة 2")
تأكد_يساوي(ف("brown winter summer summer lazy item"), ["tem", "azy", "ummer", "ummer", "inter"], "حالة 3")
تأكد_يساوي(ف("eye purple lazy moon tree"), ["ree", "oon", "azy", "urple"], "حالة 4")
تأكد_يساوي(ف("rocket planet banana tent star kayak winter jumps"), ["inter", "tar", "ent", "anana", "lanet", "ocket"], "حالة 5")
