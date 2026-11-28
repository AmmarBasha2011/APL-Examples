# مثال 10395 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter late, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10395-words-late-twice-join.apl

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
    لو w[0] >= "m":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window over tree"), "windowwindow overover treetree", "حالة 2")
تأكد_يساوي(ف("winter loop ocean fox"), "winterwinter oceanocean", "حالة 3")
تأكد_يساوي(ف("brown loop purple noon jumps"), "purplepurple noonnoon", "حالة 4")
تأكد_يساوي(ف("ocean purple purple market market pencil level loop item"), "oceanocean purplepurple purplepurple marketmarket marketmarket pencilpencil", "حالة 5")
