import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../common/format.dart';
import '../../common/theme.dart';
import '../../common/widgets/space_scaffold.dart';
import '../controllers/ranking_controller.dart';
import '../models/ranking_model.dart';
import '../services/ranking_service.dart';

/// 5. 순위: 참여한 인원만큼 1등부터 마지막 등수까지 한 페이지에 보여 준다.
///
/// 스테이지가 끝나면 내 기록(걸린 시간)을 들고 이 화면으로 온다.
class RankingPage extends StatefulWidget {
  const RankingPage({super.key, this.others = exampleParticipants});

  /// 나와 함께 순위에 오를 다른 참가자. 인원이 늘면 줄도 그만큼 늘어난다.
  final List<Participant> others;

  @override
  State<RankingPage> createState() => _RankingPageState();
}

class _RankingPageState extends State<RankingPage> {
  RankingController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 스테이지가 넘겨준 내 기록을 꺼낸다.
    _controller ??= RankingController(
      myTime: ModalRoute.of(context)?.settings.arguments as Duration?,
      others: widget.others,
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = _controller!.state.entries;
    return SpaceScaffold(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
        child: Column(
          children: [
            const ScreenTitle('순위'),
            const SizedBox(height: 4),
            Text(
              '참가자 ${entries.length}명 · 빨리 다 삼킨 순서',
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, i) => _RankRow(entry: entries[i]),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.of(context)
                      .popUntil(ModalRoute.withName(AppRoutes.home)),
              child: const Text('홈으로'),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankRow extends StatelessWidget {
  const _RankRow({required this.entry});

  final RankedEntry entry;

  @override
  Widget build(BuildContext context) {
    final p = entry.participant;
    return Container(
      key: ValueKey('rank-row-${p.name}'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: p.isMe
            ? glow.withValues(alpha: 0.35)
            : Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: p.isMe ? Border.all(color: glow) : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              '${entry.rank}등',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
          Expanded(
            child: Text(
              p.name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 17,
                fontWeight: p.isMe ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ),
          Text(formatSeconds(p.time), style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
