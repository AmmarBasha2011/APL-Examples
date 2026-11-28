# مثال 18658 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر
# words filter exact, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18658-words-exact-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy"), "", "حالة 2")
تأكد_يساوي(ف("ocean winter dog noon over loop"), "einrtw", "حالة 3")
تأكد_يساوي(ف("winter silver light dog tree eye"), "einrtw", "حالة 4")
تأكد_يساوي(ف("cloud silver star quick yellow light planet"), "eilrsv", "حالة 5")
