export interface OrderLine {
    readonly sku: string;
    readonly quantity: number;
    readonly unitCents: number;
}

export interface OrderSummary {
    readonly lineCount: number;
    readonly itemCount: number;
    readonly totalCents: number;
    readonly isFreeShipping: boolean;
}

const FREE_SHIPPING_CENTS = 5000;

export function summarizeOrder(orderLines: readonly OrderLine[]): OrderSummary {
    const itemCount = orderLines.reduce((sum, orderLine) => sum + orderLine.quantity, 0);
    const totalCents = orderLines.reduce((sum, orderLine) => sum + orderLine.quantity * orderLine.unitCents, 0);
    return {
        lineCount: orderLines.length,
        itemCount,
        totalCents,
        isFreeShipping: totalCents >= FREE_SHIPPING_CENTS,
    };
}
