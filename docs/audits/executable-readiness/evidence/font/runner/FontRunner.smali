.class public final LReadiness/FontRunner;
.super Ljava/lang/Object;
.method public static main([Ljava/lang/String;)V
    .registers 9
    invoke-static {}, LReadiness/FontOracle;->array()[B
    move-result-object v0
    invoke-static {}, LReadiness/FontOracle;->array()[B
    move-result-object v1
    if-eq v0, v1, :fail
    array-length v2, v0
    const/16 v3, 70
    if-ne v2, v3, :fail
    array-length v2, v1
    if-ne v2, v3, :fail
    const/4 v2, 0
    :loop
    aget-byte v4, v0, v2
    aget-byte v5, v1, v2
    invoke-static {v2}, LReadiness/FontOracle;->row(I)I
    move-result v6
    if-ne v4, v5, :fail
    if-ne v4, v6, :fail
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;
    invoke-virtual {v7, v6}, Ljava/io/PrintStream;->println(I)V
    add-int/lit8 v2, v2, 1
    if-lt v2, v3, :loop
    const/4 v2, 0
    aget-byte v4, v1, v2
    xor-int/lit8 v5, v4, 31
    aput-byte v5, v0, v2
    aget-byte v5, v1, v2
    if-ne v4, v5, :fail
    invoke-static {v2}, LReadiness/FontOracle;->row(I)I
    move-result v6
    if-ne v4, v6, :fail
    const/4 v2, -1
    invoke-static {v2}, LReadiness/FontOracle;->row(I)I
    move-result v6
    if-ne v2, v6, :fail
    invoke-static {v3}, LReadiness/FontOracle;->row(I)I
    move-result v6
    if-ne v2, v6, :fail
    const/4 v0, 0
    invoke-static {v0}, Ljava/lang/System;->exit(I)V
    return-void
    :fail
    const/4 v0, 1
    invoke-static {v0}, Ljava/lang/System;->exit(I)V
    return-void
.end method
