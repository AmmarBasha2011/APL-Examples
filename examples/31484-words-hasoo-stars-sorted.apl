# مثال 31484 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي
# words filter hasoo, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/31484-words-hasoo-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple garden"), ["*apple*"], "حالة 2")
تأكد_يساوي(ف("star loop noon market"), ["*loop*", "*noon*"], "حالة 3")
تأكد_يساوي(ف("list planet tent data winter eye"), [], "حالة 4")
تأكد_يساوي(ف("window garden tree kayak jumps summer market data"), ["*summer*", "*tree*"], "حالة 5")
