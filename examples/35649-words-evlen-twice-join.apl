# مثال 35649 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter evlen, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35649-words-evlen-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer brown purple"), "summersummer purplepurple", "حالة 2")
تأكد_يساوي(ف("over orange yellow data"), "overover orangeorange yellowyellow datadata", "حالة 3")
تأكد_يساوي(ف("item yellow quick pencil summer garden"), "itemitem yellowyellow pencilpencil summersummer gardengarden", "حالة 4")
تأكد_يساوي(ف("bridge dog light tent noon jumps purple loop"), "bridgebridge tenttent noonnoon purplepurple looploop", "حالة 5")
