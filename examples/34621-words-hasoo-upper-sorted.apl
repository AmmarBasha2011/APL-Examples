# مثال 34621 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter hasoo, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34621-words-hasoo-upper-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the radar planet"), [], "حالة 2")
تأكد_يساوي(ف("garden loop light stone"), ["LOOP"], "حالة 3")
تأكد_يساوي(ف("dog stone orange yellow jumps noon"), ["NOON", "YELLOW"], "حالة 4")
تأكد_يساوي(ف("data purple brown silver light kayak kayak"), [], "حالة 5")
