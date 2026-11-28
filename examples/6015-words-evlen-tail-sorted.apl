# مثال 6015 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي
# words filter evlen, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/6015-words-evlen-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket cloud ocean"), ["ocket"], "حالة 2")
تأكد_يساوي(ف("winter item purple silver item garden"), ["arden", "ilver", "inter", "tem", "tem", "urple"], "حالة 3")
تأكد_يساوي(ف("loop eye list ocean night"), ["ist", "oop"], "حالة 4")
تأكد_يساوي(ف("jumps bridge window kayak item light"), ["indow", "ridge", "tem"], "حالة 5")
