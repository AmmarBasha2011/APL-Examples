# مثال 23924 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرفين، ونطلع الترتيب الأبجدي
# words filter evlen, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23924-words-evlen-two-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item kayak planet"), ["it", "pl"], "حالة 2")
تأكد_يساوي(ف("window night loop kayak"), ["lo", "wi"], "حالة 3")
تأكد_يساوي(ف("lazy rocket radar planet star"), ["la", "pl", "ro", "st"], "حالة 4")
تأكد_يساوي(ف("market list market planet jumps summer garden river"), ["ga", "li", "ma", "ma", "pl", "su"], "حالة 5")
