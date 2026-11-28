# مثال 47831 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter long, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47831-words-long-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), ["ellow"], "حالة 2")
تأكد_يساوي(ف("window summer kayak data level code"), ["ayak", "evel", "indow", "ummer"], "حالة 3")
تأكد_يساوي(ف("dog pencil item purple brown window ocean"), ["cean", "encil", "indow", "rown", "urple"], "حالة 4")
تأكد_يساوي(ف("rocket river pencil orange tree list noon"), ["encil", "iver", "ocket", "range"], "حالة 5")
