# مثال 45939 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع الحروف الأولى مدموجة
# words filter hasa, map two, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45939-words-hasa-two-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown tent"), "", "حالة 2")
تأكد_يساوي(ف("tree banana eye stone dog"), "b", "حالة 3")
تأكد_يساوي(ف("planet jumps banana eye over moon stone noon"), "pb", "حالة 4")
تأكد_يساوي(ف("code rocket loop the garden light tent data"), "gd", "حالة 5")
