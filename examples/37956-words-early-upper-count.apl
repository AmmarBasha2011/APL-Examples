# مثال 37956 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع العدد
# words filter early, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/37956-words-early-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden bridge"), 2, "حالة 2")
تأكد_يساوي(ف("tent light market list river"), 2, "حالة 3")
تأكد_يساوي(ف("eye code pencil ocean ocean garden yellow ocean"), 3, "حالة 4")
تأكد_يساوي(ف("ocean yellow list quick ocean silver river purple"), 1, "حالة 5")
