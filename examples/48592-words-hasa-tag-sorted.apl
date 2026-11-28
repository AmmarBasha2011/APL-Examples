# مثال 48592 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter hasa, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48592-words-hasa-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light rocket winter"), [], "حالة 2")
تأكد_يساوي(ف("apple brown item window tent"), ["a5"], "حالة 3")
تأكد_يساوي(ف("the tent summer river quick cloud kayak jumps"), ["k5"], "حالة 4")
تأكد_يساوي(ف("forest silver code fox planet item ocean"), ["o5", "p6"], "حالة 5")
