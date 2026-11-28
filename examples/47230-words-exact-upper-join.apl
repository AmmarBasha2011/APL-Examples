# مثال 47230 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter exact, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47230-words-exact-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud"), "", "حالة 2")
تأكد_يساوي(ف("item cloud noon yellow light jumps"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("window cloud moon pencil the ocean noon night"), "WINDOW PENCIL", "حالة 4")
تأكد_يساوي(ف("item dog pencil tent winter garden river"), "PENCIL WINTER GARDEN", "حالة 5")
