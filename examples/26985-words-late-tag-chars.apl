# مثال 26985 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال
# words filter late, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26985-words-late-tag-chars.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud window bridge"), 2, "حالة 2")
تأكد_يساوي(ف("ocean cloud jumps dog planet moon"), 6, "حالة 3")
تأكد_يساوي(ف("kayak data tent fox noon summer purple ocean"), 10, "حالة 4")
تأكد_يساوي(ف("winter orange kayak kayak market apple"), 6, "حالة 5")
