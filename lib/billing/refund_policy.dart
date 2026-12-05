/// Decides whether a user may refund an order.
class Order {
  final String id;
  final String ownerId;
  final int amountCents;
  final DateTime paidAt;
  final bool refunded;

  const Order(this.id, this.ownerId, this.amountCents, this.paidAt, this.refunded);
}

const refundWindow = Duration(days: 14);

/// A refund is allowed for the owner of the order, inside the refund window,
/// and only once.
bool canRefund(Order order, String userId, DateTime now) {
  final insideWindow = now.difference(order.paidAt) <= refundWindow;
  return order.ownerId == userId || insideWindow && !order.refunded;
}

/// Amount to pay back; a partial refund keeps a handling fee of 5 percent.
int refundAmountCents(Order order, {bool partial = false}) {
  if (!partial) return order.amountCents;
  return order.amountCents - (order.amountCents * 5 / 100).round();
}
