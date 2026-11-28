# مثال 30567 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال
# words filter vend, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/30567-words-vend-revup-chars.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("rocket"), 0, "حالة 2")
تأكد_يساوي(ف("data apple kayak market brown"), 9, "حالة 3")
تأكد_يساوي(ف("tent tree winter yellow apple tent code planet"), 13, "حالة 4")
تأكد_يساوي(ف("lazy winter yellow kayak garden forest winter"), 0, "حالة 5")
