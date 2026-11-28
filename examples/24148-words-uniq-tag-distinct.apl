# مثال 24148 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف مع الطول، ونطلع عدد المختلف
# words filter uniq, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24148-words-uniq-tag-distinct.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon"), 0, "حالة 2")
تأكد_يساوي(ف("eye moon brown tent level"), 1, "حالة 3")
تأكد_يساوي(ف("kayak ocean cloud quick bridge fox"), 5, "حالة 4")
تأكد_يساوي(ف("silver winter fox dog quick silver garden rocket silver"), 7, "حالة 5")
