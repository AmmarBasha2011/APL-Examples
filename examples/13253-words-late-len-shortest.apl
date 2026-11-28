# مثال 13253 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر
# words filter late, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13253-words-late-len-shortest.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak pencil moon"), "6", "حالة 2")
تأكد_يساوي(ف("code list eye over the item"), "4", "حالة 3")
تأكد_يساوي(ف("yellow level jumps yellow moon moon dog winter"), "6", "حالة 4")
تأكد_يساوي(ف("dog apple purple loop data noon yellow forest pencil"), "6", "حالة 5")
