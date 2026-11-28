# مثال 38783 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي
# words filter hasoo, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/38783-words-hasoo-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana"), [], "حالة 2")
تأكد_يساوي(ف("stone data over light loop lazy"), ["LOOP"], "حالة 3")
تأكد_يساوي(ف("summer list tent data winter winter forest noon"), ["SUMMER", "NOON"], "حالة 4")
تأكد_يساوي(ف("yellow dog tent winter over orange moon"), ["YELLOW", "MOON"], "حالة 5")
