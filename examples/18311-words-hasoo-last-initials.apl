# مثال 18311 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة
# words filter hasoo, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/18311-words-hasoo-last-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer stone"), "r", "حالة 2")
تأكد_يساوي(ف("summer silver ocean eye level dog"), "r", "حالة 3")
تأكد_يساوي(ف("loop eye kayak level garden noon"), "pn", "حالة 4")
تأكد_يساوي(ف("bridge radar noon market data radar kayak"), "n", "حالة 5")
