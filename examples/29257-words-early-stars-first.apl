# مثال 29257 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر
# words filter early, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29257-words-early-stars-first.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over star"), "", "حالة 2")
تأكد_يساوي(ف("cloud light tent jumps"), "*cloud*", "حالة 3")
تأكد_يساوي(ف("night lazy cloud brown planet tree dog window"), "*lazy*", "حالة 4")
تأكد_يساوي(ف("lazy summer tent data eye brown banana lazy bridge"), "*lazy*", "حالة 5")
