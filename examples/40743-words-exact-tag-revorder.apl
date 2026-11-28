# مثال 40743 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter exact, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40743-words-exact-tag-revorder.apl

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
    لو طول(w) == 4:
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter code"), ["c4"], "حالة 2")
تأكد_يساوي(ف("winter the banana fox dog purple"), [], "حالة 3")
تأكد_يساوي(ف("cloud item moon jumps cloud apple brown the"), ["m4", "i4"], "حالة 4")
تأكد_يساوي(ف("tent fox pencil summer lazy tent cloud yellow stone"), ["t4", "l4", "t4"], "حالة 5")
