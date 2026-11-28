# مثال 34335 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة
# words filter exact, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34335-words-exact-tail-join.apl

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
    لو طول(w) == 6:
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge"), "ridge", "حالة 2")
تأكد_يساوي(ف("tree fox lazy lazy pencil yellow"), "encil ellow", "حالة 3")
تأكد_يساوي(ف("river rocket stone river purple yellow apple noon"), "ocket urple ellow", "حالة 4")
تأكد_يساوي(ف("jumps lazy cloud summer forest summer planet river"), "ummer orest ummer lanet", "حالة 5")
