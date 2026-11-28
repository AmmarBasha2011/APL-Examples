# مثال 24003 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع عكس الترتيب
# words filter hasa, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24003-words-hasa-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star banana"), ["ba", "st"], "حالة 2")
تأكد_يساوي(ف("tree orange light level eye"), ["or"], "حالة 3")
تأكد_يساوي(ف("data planet purple tent quick summer fox brown"), ["pl", "da"], "حالة 4")
تأكد_يساوي(ف("list over banana eye night radar jumps planet"), ["pl", "ra", "ba"], "حالة 5")
