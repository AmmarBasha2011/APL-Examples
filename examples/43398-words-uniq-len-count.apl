# مثال 43398 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق طول الكلمة كنص، ونطلع العدد
# words filter uniq, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43398-words-uniq-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter orange the"), 3, "حالة 2")
تأكد_يساوي(ف("banana light purple tent"), 1, "حالة 3")
تأكد_يساوي(ف("code list jumps yellow winter pencil star"), 6, "حالة 4")
تأكد_يساوي(ف("rocket stone moon forest moon the silver data item"), 6, "حالة 5")
