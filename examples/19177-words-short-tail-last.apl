# مثال 19177 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر
# words filter short, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19177-words-short-tail-last.apl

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
    لو طول(w) < 5:
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow"), "", "حالة 2")
تأكد_يساوي(ف("garden star loop item ocean rocket"), "tem", "حالة 3")
تأكد_يساوي(ف("moon lazy market jumps orange quick over winter"), "ver", "حالة 4")
تأكد_يساوي(ف("eye silver tree night data moon winter pencil"), "oon", "حالة 5")
