# مثال 5051 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter nothe, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/5051-words-nothe-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level"), 1, "حالة 2")
تأكد_يساوي(ف("data market banana list"), 4, "حالة 3")
تأكد_يساوي(ف("stone kayak bridge item orange market"), 6, "حالة 4")
تأكد_يساوي(ف("night market stone winter radar tent data light planet"), 9, "حالة 5")
