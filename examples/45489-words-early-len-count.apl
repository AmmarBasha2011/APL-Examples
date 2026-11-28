# مثال 45489 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع العدد
# words filter early, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45489-words-early-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("dog eye"), 2, "حالة 2")
تأكد_يساوي(ف("light purple quick stone planet"), 1, "حالة 3")
تأكد_يساوي(ف("star rocket apple level bridge planet tree"), 3, "حالة 4")
تأكد_يساوي(ف("moon fox apple tree over tent window"), 2, "حالة 5")
