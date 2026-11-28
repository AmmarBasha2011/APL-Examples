# مثال 29875 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع العدد
# words filter uniq, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29875-words-uniq-last-count.apl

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
      r.أضف(w[-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple"), 0, "حالة 2")
تأكد_يساوي(ف("data moon dog eye night"), 2, "حالة 3")
تأكد_يساوي(ف("purple level rocket item fox summer summer stone"), 4, "حالة 4")
تأكد_يساوي(ف("the the dog yellow ocean summer star apple river"), 5, "حالة 5")
