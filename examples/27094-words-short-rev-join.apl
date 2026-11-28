# مثال 27094 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق عكس الكلمة، ونطلع الدمج بمسافة
# words filter short, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27094-words-short-rev-join.apl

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
    لو طول(w) < 4:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden window jumps"), "", "حالة 2")
تأكد_يساوي(ف("the pencil cloud code quick"), "eht", "حالة 3")
تأكد_يساوي(ف("brown apple yellow orange market silver level"), "", "حالة 4")
تأكد_يساوي(ف("market star lazy tree eye kayak"), "eye", "حالة 5")
