# مثال 21696 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع أطول عنصر
# words filter long, map two, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21696-words-long-two-longest.apl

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
    لو طول(w) > 3:
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana"), "ba", "حالة 2")
تأكد_يساوي(ف("list window winter summer eye river"), "li", "حالة 3")
تأكد_يساوي(ف("summer stone lazy silver night data cloud noon"), "su", "حالة 4")
تأكد_يساوي(ف("river forest yellow item cloud apple pencil"), "ri", "حالة 5")
