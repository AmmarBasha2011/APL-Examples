# مثال 38564 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع العدد
# words filter pal, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38564-words-pal-rev-count.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge data"), 0, "حالة 2")
تأكد_يساوي(ف("item kayak cloud banana river yellow"), 1, "حالة 3")
تأكد_يساوي(ف("moon bridge purple light planet river loop"), 0, "حالة 4")
تأكد_يساوي(ف("dog over kayak tent data apple river kayak"), 2, "حالة 5")
