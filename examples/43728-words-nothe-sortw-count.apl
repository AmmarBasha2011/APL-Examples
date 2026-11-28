# مثال 43728 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع العدد
# words filter nothe, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43728-words-nothe-sortw-count.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud planet"), 2, "حالة 2")
تأكد_يساوي(ف("jumps lazy level summer"), 4, "حالة 3")
تأكد_يساوي(ف("summer purple code ocean cloud eye radar fox"), 8, "حالة 4")
تأكد_يساوي(ف("market level window yellow winter light banana"), 7, "حالة 5")
