import 'ticket.dart';

abstract class SupportHandler {
  SupportHandler? next;

  SupportHandler setNext(SupportHandler next) => this.next = next;

  void handle(Ticket t) {
    if (canHandle(t)) {
      process(t);
    } else if (next != null) {
      next!.handle(t);
    } else {
      print('Tiket #${t.id} hal qilinmadi!');
    }
  }

  bool canHandle(Ticket t);
  void process(Ticket t);
}
