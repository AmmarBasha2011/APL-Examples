# مثال 21251 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي
# words filter vend, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/21251-words-vend-two-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket brown"), [], "حالة 2")
تأكد_يساوي(ف("ocean silver bridge item"), ["br"], "حالة 3")
تأكد_يساوي(ف("tree light apple apple purple jumps"), ["tr", "pu", "ap", "ap"], "حالة 4")
تأكد_يساوي(ف("rocket tent orange forest banana over"), ["or", "ba"], "حالة 5")
