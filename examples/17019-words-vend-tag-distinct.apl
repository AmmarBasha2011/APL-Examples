# مثال 17019 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter vend, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17019-words-vend-tag-distinct.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("apple"), 1, "حالة 2")
تأكد_يساوي(ف("bridge radar noon cloud tree star"), 2, "حالة 3")
تأكد_يساوي(ف("tree loop stone apple silver rocket noon"), 3, "حالة 4")
تأكد_يساوي(ف("purple planet silver fox garden night data summer"), 2, "حالة 5")
