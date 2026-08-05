# -*- coding: utf-8 -*-
import os
import io

base_dir = r"C:\Users\EL-YaMaMa\Desktop\Rally\Afya_Tech\lib"
assets_dir = r"C:\Users\EL-YaMaMa\Desktop\Rally\Afya_Tech\assets"
root_dir = r"C:\Users\EL-YaMaMa\Desktop\Rally\Afya_Tech"

directories = [
    "core/constants",
    "core/theme",
    "core/widgets",
    "core/l10n",
    "core/utils",
    "core/mock_data",
    "routing",
    "features/auth/presentation/screens",
    "features/doctor/onboarding/presentation/screens",
    "features/doctor/home/presentation/screens",
    "features/doctor/appointments/presentation/screens",
    "features/doctor/patients/presentation/screens",
    "features/doctor/reports/presentation/screens",
    "features/doctor/profile/presentation/screens",
    "features/receptionist/settings/presentation/screens",
    "features/receptionist/profile/presentation/screens",
    "features/receptionist/reports/presentation/screens",
    "features/receptionist/subscription/presentation/screens",
    "features/receptionist/notifications/presentation/screens",
    "features/receptionist/queue/presentation/screens"
]

for d in directories:
    os.makedirs(os.path.join(base_dir, d), exist_ok=True)

for d in ["images", "icons", "svg", "lottie", "illustrations"]:
    os.makedirs(os.path.join(assets_dir, d), exist_ok=True)

with io.open(os.path.join(root_dir, "l10n.yaml"), "w", encoding='utf-8') as f:
    f.write('''arb-dir: lib/core/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
''')

with io.open(os.path.join(base_dir, "core/l10n/app_en.arb"), "w", encoding='utf-8') as f:
    f.write('''{
  "appName": "AfyaTech",
  "cancel": "Cancel",
  "save": "Save",
  "next": "Next",
  "login": "Login"
}''')

with io.open(os.path.join(base_dir, "core/l10n/app_ar.arb"), "w", encoding='utf-8') as f:
    f.write('''{
  "appName": "عافية تك",
  "cancel": "إلغاء",
  "save": "حفظ",
  "next": "التالي",
  "login": "تسجيل الدخول"
}''')

print("Directories and l10n setup complete.")
