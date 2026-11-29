
# apl-source:1
# مثال 95548 — قائمة: نفلتر غير السالبة، نحوّل بـالبعد عن 8، نفلتر الناتج الموجبة، ونطلع أكبر قيمة (صفر لو فاضية)
# apl-source:2
# filter nonneg, map distk, filter result pos, reduce max
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95548-list2-nonneg-distk-pos-max.apl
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
      y = abs(x - 8)
      # apl-source:23
      if y > 0:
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
تأكد_يساوي(ف([5]), 3, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([23, 4, 4, 8, 10, 19]), 15, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([10, 10, -5, -1, 20, -6, 18, 14]), 12, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-8, -1, -4, -8, 12, -4, 10]), 4, "حالة 5")
# apl-source:33
