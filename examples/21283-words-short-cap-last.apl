# مثال 21283 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع آخر عنصر
# words filter short, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21283-words-short-cap-last.apl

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
    لو طول(w) < 5:
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("stone garden"), "", "حالة 2")
تأكد_يساوي(ف("fox market loop rocket silver kayak"), "Loop", "حالة 3")
تأكد_يساوي(ف("kayak radar dog apple list garden market"), "List", "حالة 4")
تأكد_يساوي(ف("fox code yellow orange rocket yellow cloud purple night"), "Code", "حالة 5")
