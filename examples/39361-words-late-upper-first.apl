# مثال 39361 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter late, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39361-words-late-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market purple eye"), "MARKET", "حالة 2")
تأكد_يساوي(ف("pencil radar tree lazy kayak winter"), "PENCIL", "حالة 3")
تأكد_يساوي(ف("night market tent ocean level"), "NIGHT", "حالة 4")
تأكد_يساوي(ف("data night planet winter radar summer moon banana"), "NIGHT", "حالة 5")
