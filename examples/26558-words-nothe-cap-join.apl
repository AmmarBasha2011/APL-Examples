# مثال 26558 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter nothe, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/26558-words-nothe-cap-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil garden"), "Pencil Garden", "حالة 2")
تأكد_يساوي(ف("tent fox moon stone ocean orange"), "Tent Fox Moon Stone Ocean Orange", "حالة 3")
تأكد_يساوي(ف("light level the silver star river window"), "Light Level Silver Star River Window", "حالة 4")
تأكد_يساوي(ف("over eye banana over dog winter planet"), "Over Eye Banana Over Dog Winter Planet", "حالة 5")
