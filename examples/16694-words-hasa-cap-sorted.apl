# مثال 16694 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter hasa, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16694-words-hasa-cap-sorted.apl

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
    لو "a" في w:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over banana"), ["Banana"], "حالة 2")
تأكد_يساوي(ف("ocean data item yellow"), ["Data", "Ocean"], "حالة 3")
تأكد_يساوي(ف("yellow code ocean yellow night light item item"), ["Ocean"], "حالة 4")
تأكد_يساوي(ف("data ocean forest night river tree item kayak planet"), ["Data", "Kayak", "Ocean", "Planet"], "حالة 5")
