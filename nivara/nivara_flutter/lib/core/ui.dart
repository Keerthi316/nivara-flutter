part of '../app/app.dart';

const forest = Color(0xff1f4d3a),
    clay = Color(0xffc55a3b),
    gold = Color(0xffd4a23a),
    ivory = Color(0xfff8f3e7),
    ink = Color(0xff2e2b26);
const indic = [
  'NotoSansTelugu',
  'NotoSansDevanagari',
  'NotoSansTamil',
  'NotoSansKannada',
  'NotoSansMalayalam',
  'NotoSansBengali',
];
ThemeData design(Demo m) {
  final dark = m.theme == 'Dark', high = m.theme == 'High contrast';
  final colors =
      ColorScheme.fromSeed(
        seedColor: forest,
        brightness: dark ? Brightness.dark : Brightness.light,
        contrastLevel: high ? 1 : 0,
      ).copyWith(
        primary: dark
            ? const Color(0xffa3dfbd)
            : high
            ? Colors.black
            : forest,
        onPrimary: dark ? ink : Colors.white,
        surface: dark ? const Color(0xff202c25) : Colors.white,
        onSurface: dark
            ? Colors.white
            : high
            ? Colors.black
            : ink,
      );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colors,
    scaffoldBackgroundColor: dark
        ? const Color(0xff111c16)
        : high
        ? Colors.white
        : ivory,
    fontFamily: 'SourceSans3',
    fontFamilyFallback: indic,
    textTheme: TextTheme(
      bodyMedium: TextStyle(fontSize: 17, color: colors.onSurface),
      bodyLarge: TextStyle(fontSize: 19, color: colors.onSurface),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: colors.primary,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontFamilyFallback: indic,
        fontSize: 23,
        fontWeight: FontWeight.w700,
        color: colors.primary,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 56),
        textStyle: const TextStyle(
          fontFamily: 'SourceSans3',
          fontFamilyFallback: indic,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    pageTransitionsTheme: m.reduced
        ? const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: StillPage(),
              TargetPlatform.iOS: StillPage(),
            },
          )
        : null,
  );
}

const gap = SizedBox(height: 14);
Widget title(BuildContext c, String text, {double size = 26, Color? color}) =>
    Text(
      c.tr(text),
      style: TextStyle(
        fontFamily: 'PlayfairDisplay',
        fontFamilyFallback: indic,
        fontSize: size,
        height: 1.23,
        fontWeight: FontWeight.w700,
        color: color ?? c.colors.primary,
      ),
    );
Widget panel(BuildContext c, List<Widget> children, {Color? color}) =>
    Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color ?? c.colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: c.model.theme == 'High contrast'
              ? Colors.black
              : c.colors.outlineVariant.withValues(alpha: .42),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
Widget button(
  BuildContext c,
  String text,
  VoidCallback? tap, {
  IconData icon = Icons.arrow_forward_rounded,
  bool quiet = false,
}) {
  final label = Text(
    c.tr(text),
    style: const TextStyle(
      fontFamily: 'SourceSans3',
      fontFamilyFallback: indic,
    ),
    textAlign: TextAlign.center,
  );
  return quiet
      ? TextButton.icon(
          onPressed: tap,
          icon: Icon(icon),
          label: label,
          style: TextButton.styleFrom(
            minimumSize: const Size(48, 52),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            textStyle: Theme.of(c).textTheme.labelLarge!.copyWith(
              fontFamily: 'SourceSans3',
              fontFamilyFallback: indic,
              fontWeight: FontWeight.w600,
              fontSize: 17,
            ),
          ),
        )
      : FilledButton.icon(onPressed: tap, icon: Icon(icon), label: label);
}

Widget row(
  BuildContext c,
  String text,
  IconData icon,
  VoidCallback tap, {
  String? sub,
  Widget? leading,
  Widget? end,
}) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: Material(
    color: c.colors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(19),
      side: BorderSide(color: c.colors.outlineVariant),
    ),
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      leading:
          leading ??
          CircleAvatar(
            backgroundColor: c.colors.primaryContainer,
            child: Icon(icon, color: c.colors.onPrimaryContainer),
          ),
      title: Text(
        c.tr(text),
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      subtitle: sub == null ? null : Text(c.tr(sub)),
      trailing: end ?? const Icon(Icons.chevron_right),
      onTap: tap,
    ),
  ),
);
Widget photo(
  int i, {
  double? size,
  double? height,
  Memory? memory,
  String? label,
}) => Semantics(
  image: true,
  label: label,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(size ?? 22),
    child: SizedBox(
      width: size ?? double.infinity,
      height: height ?? size ?? 210,
      child: memory?.id != null && memory?.bytes == null
          ? PrivatePhoto(memory!.id!, key: ObjectKey(memory))
          : i < 0 && memory?.bytes == null
          ? const Icon(Icons.photo_outlined)
          : memory?.bytes != null
          ? Image.memory(memory!.bytes!, fit: BoxFit.cover)
          : LayoutBuilder(
              builder: (c, b) {
                final side = max(b.maxWidth, b.maxHeight);
                return OverflowBox(
                  minWidth: side,
                  maxWidth: side,
                  minHeight: side,
                  maxHeight: side,
                  child: ClipRect(
                    child: OverflowBox(
                      alignment: Alignment(i % 3 - 1.0, i ~/ 3 - 1.0),
                      minWidth: side * 3,
                      maxWidth: side * 3,
                      minHeight: side * 3,
                      maxHeight: side * 3,
                      child: Image.asset('assets/family.png', fit: BoxFit.fill),
                    ),
                  ),
                );
              },
            ),
    ),
  ),
);
Widget body(List<Widget> children) => Align(
  alignment: Alignment.topCenter,
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 760),
    child: ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
      children: children,
    ),
  ),
);
Widget screen(
  BuildContext c,
  String name,
  List<Widget> items, {
  List<Widget>? actions,
  Widget? footer,
}) => Scaffold(
  bottomNavigationBar: footer,
  appBar: AppBar(title: Text(c.tr(name)), actions: actions),
  body: SafeArea(
    child: KeyedSubtree(key: ValueKey(name), child: body(items)),
  ),
);
Widget choices(
  BuildContext c,
  Iterable<String> values,
  String current,
  ValueChanged<String> onChange,
) => Wrap(
  spacing: 8,
  runSpacing: 5,
  children: [
    for (final x in values)
      ChoiceChip(
        label: Text(c.tr(x)),
        selected: current == x,
        onSelected: (_) => onChange(x),
      ),
  ],
);
Future<bool> confirm(BuildContext c, String text) async =>
    await showDialog<bool>(
      context: c,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.tr(text)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.tr('Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.tr('Confirm')),
          ),
        ],
      ),
    ) ??
    false;
void toast(BuildContext c, String message) => ScaffoldMessenger.of(c)
  ..clearSnackBars()
  ..showSnackBar(SnackBar(content: Text(c.tr(message))));
Widget field(
  BuildContext c,
  String label,
  TextEditingController controller, {
  bool required = true,
  bool password = false,
  int lines = 1,
  String? Function(String)? validate,
}) => Padding(
  padding: const EdgeInsets.only(bottom: 14),
  child: TextFormField(
    controller: controller,
    obscureText: password,
    maxLines: lines,
    decoration: InputDecoration(labelText: c.tr(label)),
    validator: (v) {
      final text = v?.trim() ?? '';
      return required && text.isEmpty ? c.tr('Required') : validate?.call(text);
    },
  ),
);
Widget demoLabel(BuildContext c) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Text(
    c.model.profile?.synthetic == true
        ? 'Synthetic family · Serverpod'
        : 'NIVARA · Local Serverpod',
    textAlign: TextAlign.center,
    style: TextStyle(fontSize: 15, color: c.colors.onSurfaceVariant),
  ),
);

class Reactive extends ConsumerWidget {
  final Widget Function(Demo) render;
  const Reactive(this.render, {super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => render(ref.watch(demo));
}

class StillPage extends PageTransitionsBuilder {
  const StillPage();
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => child;
}
