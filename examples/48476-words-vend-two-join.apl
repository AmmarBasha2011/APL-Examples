# مثال 48476 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter vend, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48476-words-vend-two-join.apl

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
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the"), "th", "حالة 2")
تأكد_يساوي(ف("noon star level the purple"), "th pu", "حالة 3")
تأكد_يساوي(ف("river star the stone over"), "th st", "حالة 4")
تأكد_يساوي(ف("purple fox lazy rocket orange eye light kayak apple"), "pu or ey ap", "حالة 5")
