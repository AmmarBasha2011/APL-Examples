# مثال 42485 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter short, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42485-words-short-cap-revorder.apl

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
    لو طول(w) < 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon banana"), ["Noon"], "حالة 2")
تأكد_يساوي(ف("dog moon moon loop forest lazy"), ["Lazy", "Loop", "Moon", "Moon", "Dog"], "حالة 3")
تأكد_يساوي(ف("pencil pencil star planet eye lazy"), ["Lazy", "Eye", "Star"], "حالة 4")
تأكد_يساوي(ف("bridge code brown loop stone cloud"), ["Loop", "Code"], "حالة 5")
