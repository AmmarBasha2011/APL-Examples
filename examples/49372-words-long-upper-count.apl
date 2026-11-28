# مثال 49372 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع العدد
# words filter long, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/49372-words-long-upper-count.apl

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
    لو طول(w) > 4:
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window bridge pencil"), 3, "حالة 2")
تأكد_يساوي(ف("quick tent item quick yellow garden"), 4, "حالة 3")
تأكد_يساوي(ف("cloud apple kayak yellow data fox"), 4, "حالة 4")
تأكد_يساوي(ف("kayak bridge cloud winter ocean tent"), 5, "حالة 5")
