# مثال 22135 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter vend, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22135-words-vend-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river window"), [], "حالة 2")
تأكد_يساوي(ف("tent silver fox tent cloud purple"), ["purplepurple"], "حالة 3")
تأكد_يساوي(ف("jumps over stone the radar bridge"), ["bridgebridge", "thethe", "stonestone"], "حالة 4")
تأكد_يساوي(ف("purple stone banana lazy rocket cloud night market forest"), ["bananabanana", "stonestone", "purplepurple"], "حالة 5")
