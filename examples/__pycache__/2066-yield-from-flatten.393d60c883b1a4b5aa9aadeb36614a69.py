
# apl-source:1
# مثال 2066 — تسطيح شجرة بمولد متداخل
# apl-source:2
# Flatten a tree with a nested generator
# apl-source:3
# Demonstrates: ولد_من، تفويض التوليد، شجرة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2066-yield-from-flatten.apl
# apl-source:6

# apl-source:7
# ولد_من بتفوّض التوليد لمولد تاني بدل حلقة تاخد منه عنصر عنصر.
# apl-source:8
# أنسب حاجة للتسطيح: كل فرع بيسلّم لمولده.
# apl-source:9

# apl-source:10
def سطّح(عنصر):
    # apl-source:11
    if isinstance(عنصر, list):
        # apl-source:12
        for فرع in عنصر:
            # apl-source:13
            yield from سطّح(فرع)
    # apl-source:14
    else:
        # apl-source:15
        yield عنصر
# apl-source:16

# apl-source:17
شجرة = [1, [2, [3, 4]], 5, [[6]]]
# apl-source:18
print(list(سطّح(شجرة)))
# apl-source:19

# apl-source:20
# نفس النتيجة بحلقة عادية
# apl-source:21
def سطّح_بحلقة(عنصر):
    # apl-source:22
    if isinstance(عنصر, list):
        # apl-source:23
        for فرع in عنصر:
            # apl-source:24
            for قيمة in سطّح_بحلقة(فرع):
                # apl-source:25
                yield قيمة
    # apl-source:26
    else:
        # apl-source:27
        yield عنصر
# apl-source:28

# apl-source:29
print(list(سطّح_بحلقة(شجرة)))
# apl-source:30

# apl-source:31
# مجموع الشجرة كلها
# apl-source:32
print(sum(سطّح(شجرة)))
# apl-source:33

# apl-source:34
# المولد مش بيبني قائمة، فبيشتغل على شجرة كبيرة
# apl-source:35
print(max(سطّح([1, [9, [2]], 5])))
# apl-source:36
