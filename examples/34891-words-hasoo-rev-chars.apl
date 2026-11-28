# مثال 34891 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق عكس الكلمة، ونطلع مجموع الأطوال
# words filter hasoo, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34891-words-hasoo-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone purple yellow"), 6, "حالة 2")
تأكد_يساوي(ف("list yellow window river"), 6, "حالة 3")
تأكد_يساوي(ف("moon planet fox summer summer planet eye banana"), 16, "حالة 4")
تأكد_يساوي(ف("radar ocean forest garden eye eye"), 0, "حالة 5")
