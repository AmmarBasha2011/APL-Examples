# مثال 41793 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع العدد
# words filter late, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41793-words-late-two-count.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("eye"), 0, "حالة 2")
تأكد_يساوي(ف("lazy banana market purple ocean"), 3, "حالة 3")
تأكد_يساوي(ف("lazy night summer noon summer quick level moon"), 6, "حالة 4")
تأكد_يساوي(ف("quick item winter fox pencil cloud yellow dog"), 4, "حالة 5")
