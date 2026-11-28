# مثال 17445 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف
# words filter uniq, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17445-words-uniq-stars-distinct.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy list"), 2, "حالة 2")
تأكد_يساوي(ف("quick star purple forest"), 3, "حالة 3")
تأكد_يساوي(ف("garden winter eye loop rocket orange winter"), 4, "حالة 4")
تأكد_يساوي(ف("silver dog forest purple orange market planet orange rocket"), 7, "حالة 5")
