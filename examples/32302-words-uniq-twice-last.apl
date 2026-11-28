# مثال 32302 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع آخر عنصر
# words filter uniq, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32302-words-uniq-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop apple jumps"), "jumpsjumps", "حالة 2")
تأكد_يساوي(ف("night light orange river brown"), "brownbrown", "حالة 3")
تأكد_يساوي(ف("item yellow bridge window tree"), "bridgebridge", "حالة 4")
تأكد_يساوي(ف("noon planet jumps pencil bridge night river"), "nightnight", "حالة 5")
