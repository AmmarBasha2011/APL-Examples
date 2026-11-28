# مثال 10980 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter hasoo, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/10980-words-hasoo-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river silver window"), [], "حالة 2")
تأكد_يساوي(ف("fox eye river night night"), [], "حالة 3")
تأكد_يساوي(ف("kayak night cloud apple brown"), ["aelpp"], "حالة 4")
تأكد_يساوي(ف("list yellow winter banana yellow summer forest light"), ["emmrsu", "ellowy", "ellowy"], "حالة 5")
