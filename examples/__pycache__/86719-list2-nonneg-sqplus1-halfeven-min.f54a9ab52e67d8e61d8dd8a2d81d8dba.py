
# apl-source:1
# مثال 86719 — قائمة: نفلتر غير السالبة، نحوّل بـمربع زائد واحد، نفلتر الناتج اللي نصفها زوجي، ونطلع أصغر قيمة (صفر لو فاضية)
# apl-source:2
# filter nonneg, map sqplus1, filter result halfeven, reduce min
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/86719-list2-nonneg-sqplus1-halfeven-min.apl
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
    if x >= 0:
      # apl-source:22
      y = x * x + 1
      # apl-source:23
      if y // 2 % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return min(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([28]), 785, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([29, 13, 22, 3, 10, 2]), 5, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([12, 28, 15, 7, 15, 23, 6, 24]), 37, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-7, -4, 7, -9, -1, 13, 30, 0, 12]), 1, "حالة 5")
# apl-source:33
