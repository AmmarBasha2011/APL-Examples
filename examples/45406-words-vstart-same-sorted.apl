# مثال 45406 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي
# words filter vstart, map same, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/45406-words-vstart-same-sorted.apl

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
      r.أضف(w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item loop"), ["item"], "حالة 2")
تأكد_يساوي(ف("ocean moon fox code over purple"), ["ocean", "over"], "حالة 3")
تأكد_يساوي(ف("ocean item code level summer kayak river"), ["item", "ocean"], "حالة 4")
تأكد_يساوي(ف("fox data garden market stone kayak"), [], "حالة 5")
