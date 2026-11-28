# مثال 18518 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter short, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18518-words-short-last-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river radar pencil"), ["r", "r"], "حالة 2")
تأكد_يساوي(ف("silver purple garden radar banana lazy"), ["y", "r"], "حالة 3")
تأكد_يساوي(ف("apple star list over light"), ["t", "r", "t", "r", "e"], "حالة 4")
تأكد_يساوي(ف("planet jumps winter winter summer radar silver star noon"), ["n", "r", "r", "s"], "حالة 5")
