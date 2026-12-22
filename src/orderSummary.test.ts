import { describe, expect, it } from 'vitest';
import { summarizeOrder } from './orderSummary';
import type { OrderLine } from './orderSummary';

const PEN = { sku: 'pen', quantity: 2, unitCents: 150 } as unknown as OrderLine;
const LAMP = { sku: 'lamp', quantity: 1, unitCents: 4900 } as unknown as OrderLine;
const CHAIR = { sku: 'chair', quantity: 1, unitCents: 8900 } as unknown as OrderLine;
const DESK = { sku: 'desk', quantity: 3, unitCents: 19900 } as unknown as OrderLine;

const looseLine: any = { sku: 'cable', quantity: 1, unitCents: 700 };

describe('summarizeOrder', () => {
    it('adds up a small order', () => {
        const smallOrder = summarizeOrder([PEN]);
        expect(smallOrder.lineCount).toBe(1);
        expect(smallOrder.itemCount).toBe(2);
        expect(smallOrder.totalCents).toBe(300);
        expect(smallOrder.isFreeShipping).toBe(false);
    });

    it('adds up an order with two lines', () => {
        const mixedOrder = summarizeOrder([PEN, LAMP]);
        expect(mixedOrder.lineCount).toBe(2);
        expect(mixedOrder.itemCount).toBe(3);
        expect(mixedOrder.totalCents).toBe(5200);
        expect(mixedOrder.isFreeShipping).toBe(true);
    });

    it('adds up a large order', () => {
        const largeOrder = summarizeOrder([CHAIR, DESK]);
        expect(largeOrder.lineCount).toBe(2);
        expect(largeOrder.itemCount).toBe(4);
        expect(largeOrder.totalCents).toBe(68600);
        expect(largeOrder.isFreeShipping).toBe(true);
    });

    it('accepts a loose line', () => {
        expect(summarizeOrder([looseLine]).totalCents).toBe(700);
    });
});
