# مثال 41326 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع متوسط الطول (قسمة صحيحة)
# words filter nothe, map sortw, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41326-words-nothe-sortw-avglen.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone over"), 4, "حالة 2")
تأكد_يساوي(ف("summer fox jumps night orange item"), 4, "حالة 3")
تأكد_يساوي(ف("silver purple eye tent stone lazy dog light"), 4, "حالة 4")
تأكد_يساوي(ف("winter star planet river stone tree orange"), 5, "حالة 5")
