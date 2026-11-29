
# apl-source:1
# مثال 63734 — قائمة: نفلتر الأصغر من 3، نحوّل بـضعف زائد واحد، نفلتر الناتج اللي قيمتها المطلقة أكبر من 3، ونطلع مجموع أول اثنين
# apl-source:2
# filter ltk, map dplus1, filter result absgt, reduce top2
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/63734-list2-ltk-dplus1-absgt-top2.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x < 3:
      # apl-source:22
      y = 2 * x + 1
      # apl-source:23
      if abs(y) > 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r[:2])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([5, -2, 2]), 5, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([17, 0, 12, 4, -2, 26]), 0, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-3, 19, 16, 10]), -5, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([2, 6, -1, 25, 16]), 5, "حالة 5")
# apl-source:31
