# مثال 35851 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي
# words filter hasoo, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/35851-words-hasoo-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market apple"), ["Apple"], "حالة 2")
تأكد_يساوي(ف("radar dog winter loop winter banana"), ["Loop"], "حالة 3")
تأكد_يساوي(ف("summer banana data list light over"), ["Summer"], "حالة 4")
تأكد_يساوي(ف("market pencil summer market garden cloud planet"), ["Summer"], "حالة 5")
