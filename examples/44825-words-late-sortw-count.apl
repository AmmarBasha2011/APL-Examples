# مثال 44825 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع العدد
# words filter late, map sortw, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/44825-words-late-sortw-count.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("ocean kayak jumps"), 1, "حالة 2")
تأكد_يساوي(ف("tree code cloud kayak quick kayak"), 2, "حالة 3")
تأكد_يساوي(ف("item rocket silver ocean rocket fox tent river"), 6, "حالة 4")
تأكد_يساوي(ف("banana window data radar over bridge apple orange"), 4, "حالة 5")
