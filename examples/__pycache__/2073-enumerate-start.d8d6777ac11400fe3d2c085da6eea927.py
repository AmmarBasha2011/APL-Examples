
# apl-source:1
# مثال 2073 — عدّاد ببداية
# apl-source:2
# Enumerate from a start value
# apl-source:3
# Demonstrates: enumerate، بداية، ترقيم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2073-enumerate-start.apl
# apl-source:6

# apl-source:7
# enumerate بتدي العنصر ورقمه. الوسيط التاني بيخلي الترقيم يبدأ من رقم تاني،
# apl-source:8
# زي ترقيم بنود فاتورة من 1 بدل 0.
# apl-source:9

# apl-source:10
خطوات = ["اغسل", "اشطف", "جفف"]
# apl-source:11
for رقم, خطوة in enumerate(خطوات, 1):
    # apl-source:12
    print(رقم, "-", خطوة)
# apl-source:13

# apl-source:14
# من 100: ترقيم فواتير
# apl-source:15
for رقم, بند in enumerate(["كتاب", "قلم"], 101):
    # apl-source:16
    print("فاتورة", رقم, بند)
# apl-source:17

# apl-source:18
# العكس: من العناصر للأرقام
# apl-source:19
مواضع = {اسم: i for i, اسم in enumerate(خطوات)}
# apl-source:20
print(مواضع)
# apl-source:21

# apl-source:22
# ترقيم تنازلي
# apl-source:23
for رقم, خطوة in enumerate(خطوات, 0):
    # apl-source:24
    print(len(خطوات) - رقم, خطوة)
# apl-source:25
