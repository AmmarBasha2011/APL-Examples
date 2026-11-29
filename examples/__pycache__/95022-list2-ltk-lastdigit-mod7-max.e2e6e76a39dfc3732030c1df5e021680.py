
# apl-source:1
# مثال 95022 — قائمة: نفلتر الأصغر من 4، نحوّل بـآخر رقم، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع أكبر قيمة (صفر لو فاضية)
# apl-source:2
# filter ltk, map lastdigit, filter result mod7, reduce max
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95022-list2-ltk-lastdigit-mod7-max.apl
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
    if x < 4:
      # apl-source:22
      y = abs(x) % 10
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([-4, 22, 24]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([27, 3, -4, 7, 14]), 0, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([7, 2, 24, 16, 21, 20]), 2, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([15, 22, 23, -1, 12]), 1, "حالة 5")
# apl-source:33
