# مثال 15764 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر
# words filter early, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/15764-words-early-sortw-shortest.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "", "حالة 2")
تأكد_يساوي(ف("planet yellow stone tent fox moon"), "fox", "حالة 3")
تأكد_يساوي(ف("light orange kayak ocean tree banana level apple"), "ghilt", "حالة 4")
تأكد_يساوي(ف("night dog tree forest jumps radar river list the"), "dgo", "حالة 5")
