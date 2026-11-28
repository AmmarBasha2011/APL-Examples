# مثال 8030 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة
# words filter hasoo, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8030-words-hasoo-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple jumps"), "", "حالة 2")
تأكد_يساوي(ف("lazy planet silver noon"), "NOON", "حالة 3")
تأكد_يساوي(ف("fox radar apple silver star lazy apple data"), "ELPPAELPPA", "حالة 4")
تأكد_يساوي(ف("ocean summer tree loop window kayak noon"), "REMMUSEERTPOOLNOON", "حالة 5")
