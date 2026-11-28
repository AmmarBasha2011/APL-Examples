# مثال 22163 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter hasa, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/22163-words-hasa-first-revorder.apl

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
    لو "a" في w:
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market purple dog"), ["m"], "حالة 2")
تأكد_يساوي(ف("list silver garden night pencil tree"), ["g"], "حالة 3")
تأكد_يساوي(ف("eye moon eye forest data"), ["d"], "حالة 4")
تأكد_يساوي(ف("data bridge tent the loop river forest"), ["d"], "حالة 5")
