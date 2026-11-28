# مثال 46875 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع مجموع الأطوال
# words filter hasoo, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/46875-words-hasoo-last-chars.apl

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
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data"), 0, "حالة 2")
تأكد_يساوي(ف("yellow jumps planet quick silver tent"), 1, "حالة 3")
تأكد_يساوي(ف("light item apple jumps list ocean"), 1, "حالة 4")
تأكد_يساوي(ف("item item bridge summer yellow yellow over radar"), 3, "حالة 5")
