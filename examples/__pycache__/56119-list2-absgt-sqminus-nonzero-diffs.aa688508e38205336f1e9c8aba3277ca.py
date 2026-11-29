
# apl-source:1
# مثال 56119 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 5، نحوّل بـمربع ناقص العدد، نفلتر الناتج غير الصفرية، ونطلع فروق العناصر المتجاورة
# apl-source:2
# filter absgt, map sqminus, filter result nonzero, reduce diffs
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/56119-list2-absgt-sqminus-nonzero-diffs.apl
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
    if abs(x) > 5:
      # apl-source:22
      y = x * x - x
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return [r[i + 1] - r[i] for i in range(len(r) - 1)]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-2, 0, 22]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([11, 7, 25, -5, 30]), [-68, 558, 270], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([25, -5, 28, 2, 2, 4, 8, 11]), [156, -700, 54], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([23, -4, 3, 11, 6, 3, 5, -8, 3]), [-396, -80, 42], "حالة 5")
# apl-source:31
