# مثال 42239 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter late, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42239-words-late-tag-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden garden light"), [], "حالة 2")
تأكد_يساوي(ف("winter window garden light noon banana"), ["n4", "w6", "w6"], "حالة 3")
تأكد_يساوي(ف("winter item brown yellow moon item"), ["m4", "w6", "y6"], "حالة 4")
تأكد_يساوي(ف("purple kayak loop moon noon forest quick silver"), ["m4", "n4", "p6", "q5", "s6"], "حالة 5")
