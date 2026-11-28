# مثال 10896 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع العدد
# words filter nothe, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10896-words-nothe-tag-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("loop list"), 2, "حالة 2")
تأكد_يساوي(ف("code star silver radar"), 4, "حالة 3")
تأكد_يساوي(ف("planet lazy moon cloud quick code"), 6, "حالة 4")
تأكد_يساوي(ف("tree over tree star planet apple level ocean"), 8, "حالة 5")
