# مثال 44083 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة
# words filter evlen, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44083-words-evlen-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop purple loop"), "POOL ELPRUP POOL", "حالة 2")
تأكد_يساوي(ف("kayak yellow loop noon"), "WOLLEY POOL NOON", "حالة 3")
تأكد_يساوي(ف("data level window pencil radar the rocket"), "ATAD WODNIW LICNEP TEKCOR", "حالة 4")
تأكد_يساوي(ف("light banana dog fox garden item"), "ANANAB NEDRAG METI", "حالة 5")
