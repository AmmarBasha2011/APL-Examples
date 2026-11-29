# مثال 65255 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع عكس الترتيب
# words filter early, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/65255-words-early-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window data jumps"), ["j", "d"], "حالة 2")
تأكد_يساوي(ف("kayak list summer purple market"), ["l", "k"], "حالة 3")
تأكد_يساوي(ف("level dog tree dog pencil loop"), ["l", "d", "d", "l"], "حالة 4")
تأكد_يساوي(ف("garden the garden river yellow garden"), ["g", "g", "g"], "حالة 5")
