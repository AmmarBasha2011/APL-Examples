# مثال 47871 — جملة: ناخد الكلمات المتماثلة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter pal, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/47871-words-pal-sortw-sorted.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud kayak"), ["aakky"], "حالة 2")
تأكد_يساوي(ف("kayak moon purple kayak loop night"), ["aakky", "aakky"], "حالة 3")
تأكد_يساوي(ف("cloud stone night level yellow"), ["eellv"], "حالة 4")
تأكد_يساوي(ف("river noon river light tent over kayak pencil"), ["aakky", "nnoo"], "حالة 5")
