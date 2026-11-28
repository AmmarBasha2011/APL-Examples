# مثال 25906 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي
# words filter evlen, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/25906-words-evlen-rev-sorted.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver"), ["revlis"], "حالة 2")
تأكد_يساوي(ف("kayak eye forest noon"), ["noon", "tserof"], "حالة 3")
تأكد_يساوي(ف("tent over kayak item noon tent fox"), ["meti", "noon", "revo", "tnet", "tnet"], "حالة 4")
تأكد_يساوي(ف("yellow pencil silver moon winter rocket rocket"), ["licnep", "noom", "retniw", "revlis", "tekcor", "tekcor", "wolley"], "حالة 5")
