# مثال 25270 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرفين، ونطلع العدد
# words filter pal, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25270-words-pal-two-count.apl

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
    لو w == w[::-1]:
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon level fox"), 2, "حالة 2")
تأكد_يساوي(ف("stone dog window tree"), 0, "حالة 3")
تأكد_يساوي(ف("ocean purple river river night purple brown ocean"), 0, "حالة 4")
تأكد_يساوي(ف("silver star noon forest winter over"), 1, "حالة 5")
