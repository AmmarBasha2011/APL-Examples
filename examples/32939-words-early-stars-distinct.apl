# مثال 32939 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف
# words filter early, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32939-words-early-stars-distinct.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar data"), 1, "حالة 2")
تأكد_يساوي(ف("river quick stone jumps"), 1, "حالة 3")
تأكد_يساوي(ف("moon river light star radar market pencil orange"), 1, "حالة 4")
تأكد_يساوي(ف("brown level dog moon garden light dog window garden"), 5, "حالة 5")
