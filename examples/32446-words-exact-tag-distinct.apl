# مثال 32446 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter exact, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32446-words-exact-tag-distinct.apl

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
    لو طول(w) == 6:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick purple"), 1, "حالة 2")
تأكد_يساوي(ف("star bridge tree star eye"), 1, "حالة 3")
تأكد_يساوي(ف("data garden star rocket eye winter noon ocean"), 3, "حالة 4")
تأكد_يساوي(ف("silver level night star silver quick over star"), 1, "حالة 5")
