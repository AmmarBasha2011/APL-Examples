# مثال 31120 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter early, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31120-words-early-tag-revorder.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange moon"), [], "حالة 2")
تأكد_يساوي(ف("yellow window stone fox"), ["f3"], "حالة 3")
تأكد_يساوي(ف("quick market pencil light stone"), ["l5"], "حالة 4")
تأكد_يساوي(ف("dog garden silver noon radar ocean moon river jumps"), ["j5", "g6", "d3"], "حالة 5")
