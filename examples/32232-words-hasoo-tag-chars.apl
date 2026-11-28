# مثال 32232 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق أول حرف مع الطول، ونطلع مجموع الأطوال
# words filter hasoo, map tag, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32232-words-hasoo-tag-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow the summer"), 4, "حالة 2")
تأكد_يساوي(ف("garden over bridge yellow dog"), 2, "حالة 3")
تأكد_يساوي(ف("pencil tree window planet data stone winter over"), 2, "حالة 4")
تأكد_يساوي(ف("orange window planet fox loop rocket radar stone"), 2, "حالة 5")
