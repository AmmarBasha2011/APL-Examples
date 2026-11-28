# مثال 11547 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع أول عنصر
# words filter long, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11547-words-long-cap-first.apl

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
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden star summer"), "Garden", "حالة 2")
تأكد_يساوي(ف("pencil planet dog planet garden lazy"), "Pencil", "حالة 3")
تأكد_يساوي(ف("the winter quick quick level"), "Winter", "حالة 4")
تأكد_يساوي(ف("banana loop brown orange night the forest"), "Banana", "حالة 5")
