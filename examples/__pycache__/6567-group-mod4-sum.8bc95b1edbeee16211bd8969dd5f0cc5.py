
# apl-source:1
# مثال 6567 — المجموع لكل مجموعة حسب باقي 4
# apl-source:2
# Group by mod4, aggregate sum
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6567-group-mod4-sum.apl
# apl-source:6

# apl-source:7
# قاموس مفتاحه المجموعة
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ق):
  # apl-source:18
  د = {}
  # apl-source:19
  for خ in ق:
    # apl-source:20
    ك = خ % 4
    # apl-source:21
    if ك in د:
      # apl-source:22
      د[ك] = د[ك] + خ
    # apl-source:23
    else:
      # apl-source:24
      د[ك] = خ
  # apl-source:25
  return د
# apl-source:26

# apl-source:27
تأكد_يساوي(ف([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]), {1: 15, 2: 18, 3: 21, 0: 24}, "حالة 1")
# apl-source:28
تأكد_يساوي(ف([15, 22, 31, 8, 47, 53, 60, 2]), {3: 93, 2: 24, 0: 68, 1: 53}, "حالة 2")
# apl-source:29
تأكد_يساوي(ف([5, 5, 5, 6, 6, 7]), {1: 15, 2: 12, 3: 7}, "حالة 3")
# apl-source:30
تأكد_يساوي(ف([33, 12, 48, 7, 19, 26]), {1: 33, 0: 60, 3: 26, 2: 26}, "حالة 4")
# apl-source:31
