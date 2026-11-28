# مثال 45248 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب
# words filter long, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45248-words-long-cap-revorder.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("purple loop"), ["Loop", "Purple"], "حالة 2")
تأكد_يساوي(ف("tent code item forest apple"), ["Apple", "Forest", "Item", "Code", "Tent"], "حالة 3")
تأكد_يساوي(ف("eye level jumps market summer banana"), ["Banana", "Summer", "Market", "Jumps", "Level"], "حالة 4")
تأكد_يساوي(ف("item kayak dog rocket over kayak code pencil"), ["Pencil", "Code", "Kayak", "Over", "Rocket", "Kayak", "Item"], "حالة 5")
