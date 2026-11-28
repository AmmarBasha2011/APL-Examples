# مثال 11216 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الدمج بمسافة
# words filter long, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/11216-words-long-upper-join.apl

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
    لو طول(w) > 3:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "CODE", "حالة 2")
تأكد_يساوي(ف("over brown light night planet radar"), "OVER BROWN LIGHT NIGHT PLANET RADAR", "حالة 3")
تأكد_يساوي(ف("loop dog star list summer"), "LOOP STAR LIST SUMMER", "حالة 4")
تأكد_يساوي(ف("lazy bridge ocean code yellow planet the"), "LAZY BRIDGE OCEAN CODE YELLOW PLANET", "حالة 5")
