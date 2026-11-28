# مثال 45320 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف مع الطول، ونطلع الحروف الأولى مدموجة
# words filter long, map tag, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45320-words-long-tag-initials.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night purple night"), "npn", "حالة 2")
تأكد_يساوي(ف("winter river fox tent forest brown"), "wrtfb", "حالة 3")
تأكد_يساوي(ف("fox rocket night radar market planet orange ocean"), "rnrmpoo", "حالة 4")
تأكد_يساوي(ف("list noon window the noon loop"), "lnwnl", "حالة 5")
