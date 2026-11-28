# مثال 31702 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع آخر عنصر
# words filter early, map tag, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31702-words-early-tag-last.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden winter eye"), "e3", "حالة 2")
تأكد_يساوي(ف("summer ocean code orange"), "c4", "حالة 3")
تأكد_يساوي(ف("lazy pencil apple item tree window"), "i4", "حالة 4")
تأكد_يساوي(ف("purple summer radar noon pencil jumps yellow stone"), "j5", "حالة 5")
