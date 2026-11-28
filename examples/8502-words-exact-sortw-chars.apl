# مثال 8502 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال
# words filter exact, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8502-words-exact-sortw-chars.apl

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
    لو طول(w) == 4:
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest summer"), 0, "حالة 2")
تأكد_يساوي(ف("brown purple fox data eye radar"), 4, "حالة 3")
تأكد_يساوي(ف("ocean item quick tent dog the"), 8, "حالة 4")
تأكد_يساوي(ف("list tent window dog pencil rocket purple brown summer"), 8, "حالة 5")
