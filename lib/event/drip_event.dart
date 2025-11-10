import 'package:mika/event/sync_event_base.dart';

class DripEvent extends SyncEvent{
  final String message;

  DripEvent(this.message);
}
