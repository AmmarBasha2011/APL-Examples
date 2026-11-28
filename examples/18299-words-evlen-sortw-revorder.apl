# مثال 18299 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter evlen, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18299-words-evlen-sortw-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("dog"), [], "حالة 2")
تأكد_يساوي(ف("star lazy bridge over list quick"), ["ilst", "eorv", "bdegir", "alyz", "arst"], "حالة 3")
تأكد_يساوي(ف("bridge star pencil purple noon radar yellow"), ["ellowy", "nnoo", "elppru", "ceilnp", "arst", "bdegir"], "حالة 4")
تأكد_يساوي(ف("purple garden market jumps brown orange"), ["aegnor", "aekmrt", "adegnr", "elppru"], "حالة 5")
