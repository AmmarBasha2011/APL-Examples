# مثال 19725 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter long, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19725-words-long-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge radar lazy"), 2, "حالة 2")
تأكد_يساوي(ف("kayak market cloud code"), 3, "حالة 3")
تأكد_يساوي(ف("radar apple apple the star planet tree yellow"), 4, "حالة 4")
تأكد_يساوي(ف("banana cloud tent data night cloud silver ocean winter"), 6, "حالة 5")
