# مثال 31732 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة
# words filter uniq, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31732-words-uniq-tag-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple ocean"), "o5", "حالة 2")
تأكد_يساوي(ف("loop river summer tree window banana"), "", "حالة 3")
تأكد_يساوي(ف("orange noon winter yellow item jumps silver over"), "o6 w6 i4 j5 s6 o4", "حالة 4")
تأكد_يساوي(ف("star orange fox tent noon jumps tent river planet"), "s4 o6 f3 j5 p6", "حالة 5")
