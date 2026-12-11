
# apl-source:1
# مثال 2077 — صلاحيات بأعلام البتات
# apl-source:2
# Permissions as bit flags
# apl-source:3
# Demonstrates: بتات، أدوار، فحص مركب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2077-permission-flags.apl
# apl-source:6

# apl-source:7
# كل صلاحية رقم بت واحد شغال. تجمعهم بـ|، وتفحصهم بـ&.
# apl-source:8
# الطريقة دي بتخلي مجموعة صلاحيات رقم واحد بدل قائمة.
# apl-source:9

# apl-source:10
قراءة = 1
# apl-source:11
كتابة = 2
# apl-source:12
تنفيذ = 4
# apl-source:13
إدارة = 8
# apl-source:14

# apl-source:15
أسماء = {قراءة: "قراءة", كتابة: "كتابة", تنفيذ: "تنفيذ", إدارة: "إدارة"}
# apl-source:16

# apl-source:17
def امنح(صلاحيات, صلاحية):
    # apl-source:18
    return صلاحيات | صلاحية
# apl-source:19

# apl-source:20
def اسحب(صلاحيات, صلاحية):
    # apl-source:21
    return صلاحيات & ~صلاحية
# apl-source:22

# apl-source:23
def فيها(صلاحيات, صلاحية):
    # apl-source:24
    return صلاحيات & صلاحية == صلاحية
# apl-source:25

# apl-source:26
def اشرح(صلاحيات):
    # apl-source:27
    نتيجة = []
    # apl-source:28
    for بت, اسم in أسماء.items():
        # apl-source:29
        if فيها(صلاحيات, بت):
            # apl-source:30
            نتيجة.append(اسم)
    # apl-source:31
    return نتيجة
# apl-source:32

# apl-source:33
محرر = امنح(امنح(قراءة, كتابة), تنفيذ)
# apl-source:34
print(محرر, اشرح(محرر))
# apl-source:35

# apl-source:36
قارئ = اسحب(محرر, كتابة)
# apl-source:37
print(اشرح(قارئ))
# apl-source:38

# apl-source:39
# كل الصلاحيات مرة واحدة
# apl-source:40
print(اشرح(قراءة | كتابة | تنفيذ | إدارة))
# apl-source:41
