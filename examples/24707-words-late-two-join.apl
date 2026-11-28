# مثال 24707 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter late, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/24707-words-late-two-join.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow summer code"), "ye su", "حالة 2")
تأكد_يساوي(ف("kayak planet purple the cloud"), "pl pu th", "حالة 3")
تأكد_يساوي(ف("item quick dog tent pencil code"), "qu te pe", "حالة 4")
تأكد_يساوي(ف("river quick noon star level fox"), "ri qu no st", "حالة 5")
