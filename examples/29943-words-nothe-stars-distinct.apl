# مثال 29943 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف
# words filter nothe, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29943-words-nothe-stars-distinct.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market pencil code"), 3, "حالة 2")
تأكد_يساوي(ف("cloud silver list cloud silver ocean"), 4, "حالة 3")
تأكد_يساوي(ف("loop item summer brown silver market window"), 7, "حالة 4")
تأكد_يساوي(ف("item cloud noon moon window jumps jumps code lazy"), 8, "حالة 5")
