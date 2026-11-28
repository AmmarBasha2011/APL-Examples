# مثال 26595 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة
# words filter short, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26595-words-short-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer"), "", "حالة 2")
تأكد_يساوي(ف("yellow fox eye lazy noon"), "foxeeyalyznnoo", "حالة 3")
تأكد_يساوي(ف("ocean dog orange river level jumps lazy level"), "dgoalyz", "حالة 4")
تأكد_يساوي(ف("ocean jumps code light fox kayak tent level"), "cdeofoxentt", "حالة 5")
