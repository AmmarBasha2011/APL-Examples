# مثال 18052 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي
# words filter long, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18052-words-long-tag-sorted.apl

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
    لو طول(w) > 3:
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the garden pencil"), ["g6", "p6"], "حالة 2")
تأكد_يساوي(ف("item window loop rocket star forest"), ["f6", "i4", "l4", "r6", "s4", "w6"], "حالة 3")
تأكد_يساوي(ف("planet quick data noon planet night winter"), ["d4", "n4", "n5", "p6", "p6", "q5", "w6"], "حالة 4")
تأكد_يساوي(ف("ocean cloud cloud eye noon cloud noon apple orange"), ["a5", "c5", "c5", "c5", "n4", "n4", "o5", "o6"], "حالة 5")
