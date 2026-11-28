# مثال 22018 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع العدد
# words filter late, map first, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22018-words-late-first-count.apl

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
      r.أضف(w[0])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver loop pencil"), 2, "حالة 2")
تأكد_يساوي(ف("planet level kayak quick orange summer"), 4, "حالة 3")
تأكد_يساوي(ف("stone code light fox garden rocket apple summer"), 3, "حالة 4")
تأكد_يساوي(ف("brown planet market dog kayak bridge item"), 2, "حالة 5")
