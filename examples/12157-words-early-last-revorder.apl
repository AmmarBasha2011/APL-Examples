# مثال 12157 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter early, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12157-words-early-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog cloud"), ["d", "g"], "حالة 2")
تأكد_يساوي(ف("tree eye forest banana"), ["a", "t", "e"], "حالة 3")
تأكد_يساوي(ف("winter summer river dog pencil lazy list"), ["t", "y", "g"], "حالة 4")
تأكد_يساوي(ف("night orange pencil moon market pencil tent"), [], "حالة 5")
