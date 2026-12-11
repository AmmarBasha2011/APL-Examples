# مثال 2851 — تدوير المفاتيح
# Rotating API keys
# Demonstrates: أمان، مواعيد، التزام
#
# Run:  python apl.py examples/2851-key-rotation.apl

# كل مفتاح بيتدور كل 90 يوم، واللي عدّى بيتم إيقافه.

import datetime

مفاتيح = [("مفتاح 1", datetime.date(2026, 10, 1)), ("مفتاح 2", datetime.date(2026, 6, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل م في مفاتيح:
    فرق = (اليوم - م[1]).days
    لو فرق > 90:
        اطبع("أوقف وبدّل:", م[0])
    وإلا:
        اطبع("سليم:", م[0])
