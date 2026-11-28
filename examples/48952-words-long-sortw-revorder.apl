# مثال 48952 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب
# words filter long, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/48952-words-long-sortw-revorder.apl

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
    لو طول(w) > 3:
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), ["adegnr"], "حالة 2")
تأكد_يساوي(ف("garden list brown jumps window"), ["dinoww", "jmpsu", "bnorw", "ilst", "adegnr"], "حالة 3")
تأكد_يساوي(ف("quick noon window ocean silver market item"), ["eimt", "aekmrt", "eilrsv", "aceno", "dinoww", "nnoo", "cikqu"], "حالة 4")
تأكد_يساوي(ف("list quick stone light noon winter"), ["einrtw", "nnoo", "ghilt", "enost", "cikqu", "ilst"], "حالة 5")
