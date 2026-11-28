# مثال 16778 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع عدد المختلف
# words filter vstart, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/16778-words-vstart-upper-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("night level loop"), 0, "حالة 2")
تأكد_يساوي(ف("night window cloud apple code"), 1, "حالة 3")
تأكد_يساوي(ف("dog the winter apple over the orange summer"), 3, "حالة 4")
تأكد_يساوي(ف("item loop bridge winter data garden"), 1, "حالة 5")
