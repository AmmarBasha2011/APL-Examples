# مثال 30245 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع مجموع الأطوال
# words filter hasa, map first, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30245-words-hasa-first-chars.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest purple tree"), 0, "حالة 2")
تأكد_يساوي(ف("fox planet fox stone eye window"), 1, "حالة 3")
تأكد_يساوي(ف("lazy planet market pencil market moon forest"), 4, "حالة 4")
تأكد_يساوي(ف("light dog radar the level kayak banana item tent"), 3, "حالة 5")
