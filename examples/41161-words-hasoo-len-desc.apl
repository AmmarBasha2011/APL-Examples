# مثال 41161 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق طول الكلمة كنص، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map len, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/41161-words-hasoo-len-desc.apl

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
      r.أضف(str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet winter"), [], "حالة 2")
تأكد_يساوي(ف("cloud yellow light orange banana"), ["6"], "حالة 3")
تأكد_يساوي(ف("code noon winter code noon market radar"), ["4", "4"], "حالة 4")
تأكد_يساوي(ف("summer garden quick jumps summer level market"), ["6", "6"], "حالة 5")
