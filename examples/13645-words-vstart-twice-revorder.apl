# مثال 13645 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع عكس الترتيب
# words filter vstart, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13645-words-vstart-twice-revorder.apl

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
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak night orange"), ["orangeorange"], "حالة 2")
تأكد_يساوي(ف("window silver purple eye lazy moon"), ["eyeeye"], "حالة 3")
تأكد_يساوي(ف("moon night level purple noon"), [], "حالة 4")
تأكد_يساوي(ف("noon kayak banana dog eye night cloud quick"), ["eyeeye"], "حالة 5")
