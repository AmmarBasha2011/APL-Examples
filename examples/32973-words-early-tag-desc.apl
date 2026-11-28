# مثال 32973 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter early, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32973-words-early-tag-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean tree"), [], "حالة 2")
تأكد_يساوي(ف("orange level market list bridge orange"), ["l5", "l4", "b6"], "حالة 3")
تأكد_يساوي(ف("loop radar light quick market river"), ["l5", "l4"], "حالة 4")
تأكد_يساوي(ف("over over jumps over data radar river"), ["j5", "d4"], "حالة 5")
