# مثال 38034 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter late, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38034-words-late-two-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night level"), ["ni"], "حالة 2")
تأكد_يساوي(ف("night brown ocean summer level"), ["ni", "oc", "su"], "حالة 3")
تأكد_يساوي(ف("tree fox noon night list cloud star silver"), ["ni", "no", "si", "st", "tr"], "حالة 4")
تأكد_يساوي(ف("loop river window item dog lazy yellow ocean"), ["oc", "ri", "wi", "ye"], "حالة 5")
