# مثال 29010 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع العدد
# words filter vstart, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/29010-words-vstart-upper-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean yellow market"), 1, "حالة 2")
تأكد_يساوي(ف("tent radar cloud noon market planet"), 0, "حالة 3")
تأكد_يساوي(ف("ocean star jumps star item tree tree code"), 2, "حالة 4")
تأكد_يساوي(ف("eye purple data code cloud radar tree silver"), 1, "حالة 5")
