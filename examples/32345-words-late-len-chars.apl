# مثال 32345 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق طول الكلمة كنص، ونطلع مجموع الأطوال
# words filter late, map len, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/32345-words-late-len-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps over"), 1, "حالة 2")
تأكد_يساوي(ف("stone over tent silver summer tree"), 6, "حالة 3")
تأكد_يساوي(ف("orange night jumps stone pencil moon pencil market"), 7, "حالة 4")
تأكد_يساوي(ف("yellow rocket banana loop purple yellow"), 4, "حالة 5")
