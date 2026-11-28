# مثال 33682 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter uniq, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/33682-words-uniq-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox quick"), "Fox Quick", "حالة 2")
تأكد_يساوي(ف("item yellow forest stone winter"), "Item Forest Stone Winter", "حالة 3")
تأكد_يساوي(ف("dog quick dog dog cloud pencil banana data"), "Dog Quick Dog Dog Cloud Pencil", "حالة 4")
تأكد_يساوي(ف("forest tent summer ocean window star yellow tent summer"), "Forest Ocean Star", "حالة 5")
