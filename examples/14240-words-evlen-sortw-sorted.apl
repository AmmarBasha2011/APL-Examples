# مثال 14240 — جملة: ناخد الكلمات طولها زوجي، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي
# words filter evlen, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14240-words-evlen-sortw-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night kayak code"), ["cdeo"], "حالة 2")
تأكد_يساوي(ف("bridge silver brown light eye brown"), ["bdegir", "eilrsv"], "حالة 3")
تأكد_يساوي(ف("summer banana apple tree ocean"), ["aaabnn", "eert", "emmrsu"], "حالة 4")
تأكد_يساوي(ف("bridge item rocket banana night river"), ["aaabnn", "bdegir", "cekort", "eimt"], "حالة 5")
