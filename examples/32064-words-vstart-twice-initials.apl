# مثال 32064 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة
# words filter vstart, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32064-words-vstart-twice-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon river night"), "", "حالة 2")
تأكد_يساوي(ف("orange forest code star"), "o", "حالة 3")
تأكد_يساوي(ف("fox orange kayak orange apple loop"), "ooa", "حالة 4")
تأكد_يساوي(ف("stone cloud apple rocket apple moon level"), "aa", "حالة 5")
