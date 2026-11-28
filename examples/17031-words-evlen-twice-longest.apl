# مثال 17031 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع أطول عنصر
# words filter evlen, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/17031-words-evlen-twice-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over pencil"), "pencilpencil", "حالة 2")
تأكد_يساوي(ف("noon night garden banana"), "gardengarden", "حالة 3")
تأكد_يساوي(ف("orange yellow purple garden jumps list noon brown"), "orangeorange", "حالة 4")
تأكد_يساوي(ف("winter pencil purple star light market"), "winterwinter", "حالة 5")
