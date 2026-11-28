# مثال 12063 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة
# words filter vend, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12063-words-vend-cap-cat.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night"), "", "حالة 2")
تأكد_يساوي(ف("pencil loop lazy kayak brown stone"), "Stone", "حالة 3")
تأكد_يساوي(ف("dog winter planet loop apple radar ocean radar"), "Apple", "حالة 4")
تأكد_يساوي(ف("silver rocket the over over forest level"), "The", "حالة 5")
