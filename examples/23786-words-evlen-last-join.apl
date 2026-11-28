# مثال 23786 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع الدمج بمسافة
# words filter evlen, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23786-words-evlen-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "n", "حالة 2")
تأكد_يساوي(ف("banana night kayak purple"), "a e", "حالة 3")
تأكد_يساوي(ف("lazy night market apple star"), "y t r", "حالة 4")
تأكد_يساوي(ف("cloud ocean quick fox data summer orange summer tree"), "a r e r e", "حالة 5")
