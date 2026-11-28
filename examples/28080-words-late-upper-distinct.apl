# مثال 28080 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter late, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/28080-words-late-upper-distinct.apl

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
    لو w[0] >= "m":
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest purple"), 1, "حالة 2")
تأكد_يساوي(ف("dog kayak purple list moon"), 2, "حالة 3")
تأكد_يساوي(ف("orange item night brown bridge the ocean"), 4, "حالة 4")
تأكد_يساوي(ف("tent radar kayak quick noon market"), 5, "حالة 5")
