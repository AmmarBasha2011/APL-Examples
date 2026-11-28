# مثال 19875 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter evlen, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/19875-words-evlen-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent"), ["TENT"], "حالة 2")
تأكد_يساوي(ف("purple brown over summer"), ["OVER", "PURPLE", "SUMMER"], "حالة 3")
تأكد_يساوي(ف("light garden moon pencil code market star"), ["CODE", "GARDEN", "MARKET", "MOON", "PENCIL", "STAR"], "حالة 4")
تأكد_يساوي(ف("light apple purple banana star dog"), ["BANANA", "PURPLE", "STAR"], "حالة 5")
