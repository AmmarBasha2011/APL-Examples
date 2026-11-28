# مثال 8438 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال
# words filter evlen, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8438-words-evlen-twice-chars.apl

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
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("quick code radar"), 8, "حالة 2")
تأكد_يساوي(ف("window market bridge fox apple kayak"), 36, "حالة 3")
تأكد_يساوي(ف("stone market winter cloud cloud list"), 32, "حالة 4")
تأكد_يساوي(ف("dog banana level noon silver moon kayak cloud lazy"), 48, "حالة 5")
