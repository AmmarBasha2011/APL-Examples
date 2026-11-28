# مثال 43192 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter early, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43192-words-early-twice-join.apl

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
    لو w[0] < "m":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code"), "codecode", "حالة 2")
تأكد_يساوي(ف("summer jumps apple level"), "jumpsjumps appleapple levellevel", "حالة 3")
تأكد_يساوي(ف("tent orange apple code market eye cloud silver"), "appleapple codecode eyeeye cloudcloud", "حالة 4")
تأكد_يساوي(ف("fox river banana stone jumps eye light eye"), "foxfox bananabanana jumpsjumps eyeeye lightlight eyeeye", "حالة 5")
