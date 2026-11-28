# مثال 45375 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع آخر عنصر
# words filter long, map upper, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45375-words-long-upper-last.apl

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
    لو طول(w) > 5:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list kayak planet"), "PLANET", "حالة 2")
تأكد_يساوي(ف("quick orange lazy the banana"), "BANANA", "حالة 3")
تأكد_يساوي(ف("over orange purple eye yellow"), "YELLOW", "حالة 4")
تأكد_يساوي(ف("apple planet garden orange pencil ocean tree eye"), "PENCIL", "حالة 5")
