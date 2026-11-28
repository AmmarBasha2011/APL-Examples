# مثال 13369 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج بمسافة
# words filter nothe, map two, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/13369-words-nothe-two-join.apl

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
    لو w != "the":
      r.أضف(w[:2])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "mo", "حالة 2")
تأكد_يساوي(ف("bridge summer apple market purple"), "br su ap ma pu", "حالة 3")
تأكد_يساوي(ف("light forest jumps night banana moon level item"), "li fo ju ni ba mo le it", "حالة 4")
تأكد_يساوي(ف("silver yellow over the radar night dog over jumps"), "si ye ov ra ni do ov ju", "حالة 5")
