
# apl-source:1
# مثال 95011 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 4، نحوّل بـخارج القسمة على 4 مع الباقي، نفلتر الناتج اللي بين 4 و9، ونطلع أول عنصر (-1 لو فاضية)
# apl-source:2
# filter absgt, map divmodk, filter result between, reduce first
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95011-list2-absgt-divmodk-between-first.apl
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
    if abs(x) > 4:
      # apl-source:22
      y = x // 4 + x % 4
      # apl-source:23
      if 4 <= y <= 9:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  return r[0]
# apl-source:28
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([16, 16]), 4, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([10, 21, 11, 0, 23, -2]), 4, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([2, -1, 9, -3, 1, 3, -4]), -1, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([4, 30, 27, 6, -8, 5]), 9, "حالة 5")
# apl-source:33
