import '../../features/HomeDashboard/home_dashboard_screen.dart';
import '../data/istighfar_store.dart';

HomeData homeData() {
  final all = IstighfarStore.instance.entries;
  final now = IstighfarStore.key(DateTime.now());
  final month = all.where((e) => e.date.startsWith(now.substring(0, 7))).toList();
  return HomeData(
    todayTotal: IstighfarStore.sum(all.where((e) => e.date == now)),
    monthTotal: IstighfarStore.sum(month),
    activeDays: month.map((e) => e.date).toSet().length,
    recent: [
      for (final e in all.take(3))
        RecentEntry(
          count: e.count,
          // The day the Istighfar belongs to, with the time it was recorded.
          createdAt: DateTime.parse(e.date)
              .add(Duration(hours: e.createdAt.hour, minutes: e.createdAt.minute)),
          phrase: phraseTexts[e.phraseId],
        ),
    ],
  );
}
