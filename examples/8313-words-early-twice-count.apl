# مثال 8313 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع العدد
# words filter early, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8313-words-early-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree summer tent"), 0, "حالة 2")
تأكد_يساوي(ف("jumps fox purple data silver"), 3, "حالة 3")
تأكد_يساوي(ف("forest market quick garden moon quick item star"), 3, "حالة 4")
تأكد_يساوي(ف("lazy pencil brown moon purple silver noon night"), 2, "حالة 5")
