# مثال 44240 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق عكس الكلمة، ونطلع أطول عنصر
# words filter long, map rev, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44240-words-long-rev-longest.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps garden tree"), "nedrag", "حالة 2")
تأكد_يساوي(ف("dog dog eye code the over"), "", "حالة 3")
تأكد_يساوي(ف("lazy tent dog garden brown quick purple"), "nedrag", "حالة 4")
تأكد_يساوي(ف("list ocean winter apple data market"), "retniw", "حالة 5")
