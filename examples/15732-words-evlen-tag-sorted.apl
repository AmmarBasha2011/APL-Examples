# مثال 15732 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter evlen, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15732-words-evlen-tag-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy lazy winter"), ["l4", "l4", "w6"], "حالة 2")
تأكد_يساوي(ف("jumps tree silver star yellow pencil"), ["p6", "s4", "s6", "t4", "y6"], "حالة 3")
تأكد_يساوي(ف("code silver rocket code quick stone jumps"), ["c4", "c4", "r6", "s6"], "حالة 4")
تأكد_يساوي(ف("eye fox over quick stone apple"), ["o4"], "حالة 5")
