# مثال 36816 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة كما هي، ونطلع عدد المختلف
# words filter long, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36816-words-long-same-distinct.apl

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
    لو طول(w) > 4:
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox pencil"), 1, "حالة 2")
تأكد_يساوي(ف("banana winter night loop"), 3, "حالة 3")
تأكد_يساوي(ف("quick stone stone loop jumps planet fox apple"), 5, "حالة 4")
تأكد_يساوي(ف("radar summer purple moon noon level"), 4, "حالة 5")
