# مثال 6066 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter manyv, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6066-words-manyv-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange"), "aegnor", "حالة 2")
تأكد_يساوي(ف("ocean apple stone kayak light tree"), "aceno aelpp enost aakky eert", "حالة 3")
تأكد_يساوي(ف("winter silver over pencil light code stone"), "einrtw eilrsv eorv ceilnp cdeo enost", "حالة 4")
تأكد_يساوي(ف("lazy orange summer ocean loop market over jumps lazy"), "aegnor emmrsu aceno loop aekmrt eorv", "حالة 5")
