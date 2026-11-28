# مثال 41493 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter evlen, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41493-words-evlen-upper-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the"), 0, "حالة 2")
تأكد_يساوي(ف("quick yellow tree level river"), 2, "حالة 3")
تأكد_يساوي(ف("list rocket garden banana pencil"), 5, "حالة 4")
تأكد_يساوي(ف("tree bridge bridge radar item star market code item"), 6, "حالة 5")
