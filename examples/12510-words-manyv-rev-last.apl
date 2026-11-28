# مثال 12510 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع آخر عنصر
# words filter manyv, map rev, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/12510-words-manyv-rev-last.apl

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
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver over"), "revo", "حالة 2")
تأكد_يساوي(ف("loop code item forest kayak level"), "level", "حالة 3")
تأكد_يساوي(ف("yellow item silver lazy quick jumps light loop"), "pool", "حالة 4")
تأكد_يساوي(ف("garden forest kayak list yellow code jumps planet"), "tenalp", "حالة 5")
