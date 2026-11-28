# مثال 16747 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع متوسط الطول (قسمة صحيحة)
# words filter nothe, map upper, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16747-words-nothe-upper-avglen.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night tree"), 4, "حالة 2")
تأكد_يساوي(ف("item market window river purple quick"), 5, "حالة 3")
تأكد_يساوي(ف("noon ocean ocean jumps garden brown banana"), 5, "حالة 4")
تأكد_يساوي(ف("radar tent market winter noon quick kayak ocean"), 5, "حالة 5")
