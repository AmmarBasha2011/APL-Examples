# مثال 19163 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة
# words filter manyv, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19163-words-manyv-cap-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter quick forest"), "Winter Quick Forest", "حالة 2")
تأكد_يساوي(ف("garden banana code tent"), "Garden Banana Code", "حالة 3")
تأكد_يساوي(ف("fox tent item window moon code fox"), "Item Window Moon Code", "حالة 4")
تأكد_يساوي(ف("pencil tent tree orange the summer"), "Pencil Tree Orange Summer", "حالة 5")
