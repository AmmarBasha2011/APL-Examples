# مثال 27768 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter vstart, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/27768-words-vstart-twice-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code planet market"), "", "حالة 2")
تأكد_يساوي(ف("noon planet item quick forest"), "itemitem", "حالة 3")
تأكد_يساوي(ف("forest orange lazy night winter"), "orangeorange", "حالة 4")
تأكد_يساوي(ف("market eye silver kayak bridge moon light"), "eyeeye", "حالة 5")
