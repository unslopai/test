import type { Tree } from 'web-tree-sitter';

/** Depth of every node of the given types, keyed by node id. */
export function collectNodeDepths(tree: Tree, nodeTypes: ReadonlySet<string>): Map<number, number> {
    const depthById = new Map<number, number>();
    const cursor = tree.walk();
    let hasNextNode = true;
    while (hasNextNode) {
        if (nodeTypes.has(cursor.nodeType)) depthById.set(cursor.nodeId, cursor.currentDepth);
        if (cursor.gotoFirstChild() || cursor.gotoNextSibling()) continue;
        hasNextNode = false;
        while (cursor.gotoParent()) {
            if (cursor.gotoNextSibling()) {
                hasNextNode = true;
                break;
            }
        }
    }
    cursor.delete();
    return depthById;
}
