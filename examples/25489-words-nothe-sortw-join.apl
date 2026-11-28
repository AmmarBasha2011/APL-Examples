# مثال 25489 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter nothe, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25489-words-nothe-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "cdeo", "حالة 2")
تأكد_يساوي(ف("garden kayak loop summer fox star"), "adegnr aakky loop emmrsu fox arst", "حالة 3")
تأكد_يساوي(ف("dog jumps silver ocean level cloud noon"), "dgo jmpsu eilrsv aceno eellv cdlou nnoo", "حالة 4")
تأكد_يساوي(ف("rocket data apple purple the planet eye"), "cekort aadt aelpp elppru aelnpt eey", "حالة 5")
