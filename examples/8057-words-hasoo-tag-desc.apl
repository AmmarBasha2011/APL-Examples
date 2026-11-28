# مثال 8057 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8057-words-hasoo-tag-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["a5"], "حالة 2")
تأكد_يساوي(ف("silver ocean eye level"), [], "حالة 3")
تأكد_يساوي(ف("planet level radar banana loop rocket the radar"), ["l4"], "حالة 4")
تأكد_يساوي(ف("eye kayak planet jumps brown summer cloud quick loop"), ["s6", "l4"], "حالة 5")
