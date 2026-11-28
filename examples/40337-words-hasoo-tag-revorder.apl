# مثال 40337 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب
# words filter hasoo, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/40337-words-hasoo-tag-revorder.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item radar"), [], "حالة 2")
تأكد_يساوي(ف("noon loop garden yellow brown radar"), ["y6", "l4", "n4"], "حالة 3")
تأكد_يساوي(ف("planet river data fox data purple noon"), ["n4"], "حالة 4")
تأكد_يساوي(ف("jumps light level noon dog river code fox ocean"), ["n4"], "حالة 5")
