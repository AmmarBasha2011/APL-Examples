# مثال 42974 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter evlen, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/42974-words-evlen-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer silver"), ["SILVER", "SUMMER"], "حالة 2")
تأكد_يساوي(ف("night tree garden silver brown eye"), ["SILVER", "GARDEN", "TREE"], "حالة 3")
تأكد_يساوي(ف("lazy tree night river light"), ["TREE", "LAZY"], "حالة 4")
تأكد_يساوي(ف("moon light window jumps yellow cloud loop orange garden"), ["GARDEN", "ORANGE", "LOOP", "YELLOW", "WINDOW", "MOON"], "حالة 5")
