# مثال 8235 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع عكس الترتيب
# words filter hasoo, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/8235-words-hasoo-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest jumps rocket"), [], "حالة 2")
تأكد_يساوي(ف("bridge tree stone eye"), ["TREE"], "حالة 3")
تأكد_يساوي(ف("summer window banana list silver summer rocket fox"), ["SUMMER", "SUMMER"], "حالة 4")
تأكد_يساوي(ف("cloud jumps lazy jumps purple rocket window stone code"), [], "حالة 5")
