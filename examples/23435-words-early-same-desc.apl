# مثال 23435 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي
# words filter early, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23435-words-early-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple item brown"), ["item", "brown", "apple"], "حالة 2")
تأكد_يساوي(ف("moon over item forest lazy garden"), ["lazy", "item", "garden", "forest"], "حالة 3")
تأكد_يساوي(ف("radar pencil quick pencil list data garden silver"), ["list", "garden", "data"], "حالة 4")
تأكد_يساوي(ف("list fox level bridge ocean star kayak"), ["list", "level", "kayak", "fox", "bridge"], "حالة 5")
