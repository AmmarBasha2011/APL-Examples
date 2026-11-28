# مثال 9609 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع العدد
# words filter nothe, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/9609-words-nothe-cap-count.apl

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
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean night apple"), 3, "حالة 2")
تأكد_يساوي(ف("tree tree yellow over quick eye"), 6, "حالة 3")
تأكد_يساوي(ف("list over ocean light winter market"), 6, "حالة 4")
تأكد_يساوي(ف("night purple over list radar item the winter lazy"), 8, "حالة 5")
