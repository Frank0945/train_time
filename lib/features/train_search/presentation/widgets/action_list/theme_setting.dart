import 'package:material_ui/material_ui.dart';

const themeModeMap = {
  ThemeMode.system: "使用裝置主題",
  ThemeMode.dark: "深色主題",
  ThemeMode.light: "淺色主題",
};

class ThemeSetting extends StatelessWidget {
  final ValueChanged<ThemeMode> onChanged;
  final ThemeMode themeMode;

  const ThemeSetting({
    super.key,
    required this.onChanged,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    void onTap() {
      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text("主題設定"),
            content: RadioGroup<ThemeMode>(
              groupValue: themeMode,
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
                Navigator.pop(dialogContext);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: themeModeMap.entries
                    .map(
                      (entry) => RadioListTile<ThemeMode>(
                        title: Text(entry.value),
                        value: entry.key,
                      ),
                    )
                    .toList(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text("取消"),
              ),
            ],
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12, bottom: 8),
          child: Text(
            "主題",
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ),
        ListTile(
          onTap: onTap,
          title: const Text("主題設定"),
          subtitle: const Text("依偏好選擇深色或淺色主題"),
        ),
      ],
    );
  }
}
