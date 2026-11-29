
# apl-source:1
# مثال 65335 — قائمة: نفلتر اللي خارج المدى من -2 إلى 2، نحوّل بـنصف القيمة (قسمة صحيحة)، نفلتر الناتج غير السالبة، ونطلع الفرق بين الأكبر والأصغر
# apl-source:2
# filter outside, map half, filter result nonneg, reduce spread
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/65335-list2-outside-half-nonneg-spread.apl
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
    if x > 2 or x < -2:
      # apl-source:22
      y = x // 2
      # apl-source:23
      if y >= 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(r) - min(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([4]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([26, -5, -2, 8, 26, 29, 26]), 10, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([18, 0, 23, 26]), 4, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([4, 25, 11, 22, 27, 22, -6, -2, 9]), 11, "حالة 5")
# apl-source:33
