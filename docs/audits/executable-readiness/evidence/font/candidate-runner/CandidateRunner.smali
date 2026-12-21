.class public final LReadiness/CandidateRunner;
.super Ljava/lang/Object;
.method public static main([Ljava/lang/String;)V
    .registers 5
    const/4 v0, 0
    const/16 v1, 70
    :loop
    invoke-static {v0}, LIdric/Generated;->row(I)I
    move-result v2
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;
    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(I)V
    add-int/lit8 v0, v0, 1
    if-lt v0, v1, :loop
    const/4 v0, -1
    invoke-static {v0}, LIdric/Generated;->row(I)I
    move-result v2
    if-ne v0, v2, :fail
    invoke-static {v1}, LIdric/Generated;->row(I)I
    move-result v2
    if-ne v0, v2, :fail
    const/4 v0, 0
    invoke-static {v0}, Ljava/lang/System;->exit(I)V
    return-void
    :fail
    const/4 v0, 1
    invoke-static {v0}, Ljava/lang/System;->exit(I)V
    return-void
.end method
