# مثال 13260 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع متوسط الطول (قسمة صحيحة)
# words filter vstart, map upper, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13260-words-vstart-upper-avglen.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("over code"), 4, "حالة 2")
تأكد_يساوي(ف("rocket eye radar window window summer"), 3, "حالة 3")
تأكد_يساوي(ف("river ocean purple summer orange night list forest"), 5, "حالة 4")
تأكد_يساوي(ف("stone purple winter banana tent cloud winter garden"), 0, "حالة 5")
