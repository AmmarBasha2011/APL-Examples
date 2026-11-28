# مثال 43594 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي
# words filter vend, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/43594-words-vend-upper-sorted.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden over"), [], "حالة 2")
تأكد_يساوي(ف("quick stone cloud fox"), ["STONE"], "حالة 3")
تأكد_يساوي(ف("silver night star the banana pencil rocket apple"), ["APPLE", "BANANA", "THE"], "حالة 4")
تأكد_يساوي(ف("apple code tent summer over radar"), ["APPLE", "CODE"], "حالة 5")
