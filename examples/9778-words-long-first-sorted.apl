# مثال 9778 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف، ونطلع الترتيب الأبجدي
# words filter long, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9778-words-long-first-sorted.apl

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
    لو طول(w) > 4:
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["y"], "حالة 2")
تأكد_يساوي(ف("pencil river planet radar jumps light"), ["j", "l", "p", "p", "r", "r"], "حالة 3")
تأكد_يساوي(ف("summer silver yellow noon winter pencil"), ["p", "s", "s", "w", "y"], "حالة 4")
تأكد_يساوي(ف("tree silver ocean cloud silver jumps"), ["c", "j", "o", "s", "s"], "حالة 5")
