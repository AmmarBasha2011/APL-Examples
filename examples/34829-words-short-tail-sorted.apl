# مثال 34829 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter short, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34829-words-short-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code river"), ["iver", "ode"], "حالة 2")
تأكد_يساوي(ف("garden over moon radar"), ["adar", "oon", "ver"], "حالة 3")
تأكد_يساوي(ف("loop silver night data star"), ["ata", "ight", "oop", "tar"], "حالة 4")
تأكد_يساوي(ف("list kayak summer stone jumps night"), ["ayak", "ight", "ist", "tone", "umps"], "حالة 5")
