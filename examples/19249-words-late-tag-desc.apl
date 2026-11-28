# مثال 19249 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي العكسي
# words filter late, map tag, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19249-words-late-tag-desc.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange rocket"), ["r6", "o6"], "حالة 2")
تأكد_يساوي(ف("over item the bridge"), ["t3", "o4"], "حالة 3")
تأكد_يساوي(ف("eye rocket item code light fox kayak"), ["r6"], "حالة 4")
تأكد_يساوي(ف("summer orange winter quick radar market winter purple summer"), ["w6", "w6", "s6", "s6", "r5", "q5", "p6", "o6", "m6"], "حالة 5")
