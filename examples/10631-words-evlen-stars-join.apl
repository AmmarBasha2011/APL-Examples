# مثال 10631 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة
# words filter evlen, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10631-words-evlen-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye radar item"), "*item*", "حالة 2")
تأكد_يساوي(ف("over silver the dog"), "*over* *silver*", "حالة 3")
تأكد_يساوي(ف("data orange pencil apple ocean rocket banana"), "*data* *orange* *pencil* *rocket* *banana*", "حالة 4")
تأكد_يساوي(ف("code river night rocket window item brown"), "*code* *rocket* *window* *item*", "حالة 5")
