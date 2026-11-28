# مثال 42295 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter evlen, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42295-words-evlen-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana jumps quick"), ["Banana"], "حالة 2")
تأكد_يساوي(ف("kayak market lazy tree"), ["Tree", "Lazy", "Market"], "حالة 3")
تأكد_يساوي(ف("window radar loop tent pencil cloud river purple"), ["Purple", "Pencil", "Tent", "Loop", "Window"], "حالة 4")
تأكد_يساوي(ف("tree bridge dog jumps yellow moon data banana purple"), ["Purple", "Banana", "Data", "Moon", "Yellow", "Bridge", "Tree"], "حالة 5")
