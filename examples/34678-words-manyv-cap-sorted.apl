# مثال 34678 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter manyv, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34678-words-manyv-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent river brown"), ["River"], "حالة 2")
تأكد_يساوي(ف("item code the loop tent jumps"), ["Code", "Item", "Loop"], "حالة 3")
تأكد_يساوي(ف("silver tree night light jumps noon over loop"), ["Loop", "Noon", "Over", "Silver", "Tree"], "حالة 4")
تأكد_يساوي(ف("bridge quick window item quick level radar jumps loop"), ["Bridge", "Item", "Level", "Loop", "Quick", "Quick", "Radar", "Window"], "حالة 5")
