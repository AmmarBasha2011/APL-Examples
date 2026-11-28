# مثال 14643 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع عكس الترتيب
# words filter evlen, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/14643-words-evlen-last-revorder.apl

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
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), [], "حالة 2")
تأكد_يساوي(ف("banana forest level radar brown"), ["t", "a"], "حالة 3")
تأكد_يساوي(ف("river tree star tent river silver yellow"), ["w", "r", "t", "r", "e"], "حالة 4")
تأكد_يساوي(ف("list planet tent rocket ocean data silver dog"), ["r", "a", "t", "t", "t", "t"], "حالة 5")
