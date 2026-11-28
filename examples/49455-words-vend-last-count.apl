# مثال 49455 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع العدد
# words filter vend, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49455-words-vend-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye garden"), 1, "حالة 2")
تأكد_يساوي(ف("garden yellow window over rocket"), 0, "حالة 3")
تأكد_يساوي(ف("apple jumps loop light noon purple the"), 3, "حالة 4")
تأكد_يساوي(ف("eye over over garden loop night dog banana kayak"), 2, "حالة 5")
