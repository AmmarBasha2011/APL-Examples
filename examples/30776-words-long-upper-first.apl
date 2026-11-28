# مثال 30776 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter long, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30776-words-long-upper-first.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil code"), "PENCIL", "حالة 2")
تأكد_يساوي(ف("market stone pencil market purple"), "MARKET", "حالة 3")
تأكد_يساوي(ف("forest the brown jumps quick night"), "FOREST", "حالة 4")
تأكد_يساوي(ف("cloud lazy banana brown radar market level river tent"), "CLOUD", "حالة 5")
