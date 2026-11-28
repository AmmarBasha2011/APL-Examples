# مثال 18144 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع أول عنصر
# words filter evlen, map upper, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18144-words-evlen-upper-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket"), "ROCKET", "حالة 2")
تأكد_يساوي(ف("yellow rocket list light the"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("light moon purple market dog level summer"), "MOON", "حالة 4")
تأكد_يساوي(ف("noon kayak garden apple moon level jumps quick"), "NOON", "حالة 5")
