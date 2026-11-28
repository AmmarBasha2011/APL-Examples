# مثال 40388 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة
# words filter early, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40388-words-early-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop"), "p", "حالة 2")
تأكد_يساوي(ف("list loop pencil quick forest rocket"), "tpt", "حالة 3")
تأكد_يساوي(ف("quick dog ocean code radar moon list rocket"), "get", "حالة 4")
تأكد_يساوي(ف("purple fox night loop tent stone over ocean winter"), "xp", "حالة 5")
