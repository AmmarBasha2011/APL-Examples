# مثال 32607 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter early, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32607-words-early-upper-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox quick"), "FOX", "حالة 2")
تأكد_يساوي(ف("market eye light bridge forest loop"), "EYE", "حالة 3")
تأكد_يساوي(ف("summer river market jumps winter bridge garden"), "JUMPS", "حالة 4")
تأكد_يساوي(ف("stone silver apple orange the noon lazy rocket rocket"), "APPLE", "حالة 5")
