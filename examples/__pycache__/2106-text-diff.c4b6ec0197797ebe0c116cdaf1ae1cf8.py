
# apl-source:1
# مثال 2106 — فروق بين نسختين من نص
# apl-source:2
# Differences between two versions
# apl-source:3
# Demonstrates: difflib، unified_diff، أسطر التغيير
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2106-text-diff.apl
# apl-source:6

# apl-source:7
# unified_diff بيقارن قائمتين سطر بسطر، وبيرجع الأسطر المضافة
# apl-source:8
# بعلامة + والمشالة بعلامة -، زي ما git بيعرضها.
# apl-source:9

# apl-source:10
import difflib
# apl-source:11

# apl-source:12
القديم = "الاسم: سارة\nالمدينة: القاهرة\nالوظيفة: محاسبة"
# apl-source:13
الجديد = "الاسم: سارة\nالمدينة: الجيزة\nالوظيفة: محاسبة\nالهاتف: 123"
# apl-source:14

# apl-source:15
الفروق = list(difflib.unified_diff(
    # apl-source:16
    القديم.split("\n"),
    # apl-source:17
    الجديد.split("\n"),
    # apl-source:18
    fromfile="قديم",
    # apl-source:19
    tofile="جديد",
    # apl-source:20
    lineterm="",
# apl-source:21
))
# apl-source:22

# apl-source:23
print("\n".join(الفروق))
# apl-source:24

# apl-source:25
# الأسطر اللي اتغيرت بس
# apl-source:26
print([س for س in الفروق if س.startswith("+") or س.startswith("-")])
# apl-source:27

# apl-source:28
# عدد الأسطر المضافة والمشالة
# apl-source:29
print(len([س for س in الفروق if س.startswith("+") and not س.startswith("+++")]))
# apl-source:30
print(len([س for س in الفروق if س.startswith("-") and not س.startswith("---")]))
# apl-source:31
