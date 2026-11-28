# مثال 39384 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق عكس الكلمة، ونطلع العدد
# words filter vstart, map rev, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39384-words-vstart-rev-count.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[::-1])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data forest level"), 0, "حالة 2")
تأكد_يساوي(ف("lazy star pencil over"), 1, "حالة 3")
تأكد_يساوي(ف("orange ocean quick lazy the rocket tree ocean"), 3, "حالة 4")
تأكد_يساوي(ف("cloud noon forest window list jumps noon market"), 0, "حالة 5")
