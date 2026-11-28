# مثال 23806 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع مجموع الأطوال
# words filter manyv, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23806-words-manyv-upper-chars.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree yellow forest"), 16, "حالة 2")
تأكد_يساوي(ف("loop silver ocean moon ocean dog"), 24, "حالة 3")
تأكد_يساوي(ف("lazy jumps tent yellow silver river dog"), 17, "حالة 4")
تأكد_يساوي(ف("planet brown noon orange forest purple quick dog jumps"), 33, "حالة 5")
