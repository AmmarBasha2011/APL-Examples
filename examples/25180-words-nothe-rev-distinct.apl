# مثال 25180 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع عدد المختلف
# words filter nothe, map rev, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25180-words-nothe-rev-distinct.apl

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
      r.أضف(w[::-1])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon"), 1, "حالة 2")
تأكد_يساوي(ف("stone cloud item river data fox"), 6, "حالة 3")
تأكد_يساوي(ف("ocean over list garden banana star winter star"), 7, "حالة 4")
تأكد_يساوي(ف("forest apple item silver garden code planet the data"), 8, "حالة 5")
