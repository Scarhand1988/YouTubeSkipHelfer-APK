.class Lde/luca/youtubeskip/BlackMode$1;
.super Ljava/lang/Object;
.source "BlackMode.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/BlackMode;->showBlack(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field lastTap:J

.field final synthetic this$0:Lde/luca/youtubeskip/BlackMode;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/BlackMode;)V
    .locals 0

    .prologue
    .line 85
    iput-object p1, p0, Lde/luca/youtubeskip/BlackMode$1;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 90
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v6, :cond_0

    .line 91
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 92
    iget-wide v2, p0, Lde/luca/youtubeskip/BlackMode$1;->lastTap:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    .line 93
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$1;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 94
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$1;->this$0:Lde/luca/youtubeskip/BlackMode;

    iget-object v0, v0, Lde/luca/youtubeskip/BlackMode;->onUserDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$1;->this$0:Lde/luca/youtubeskip/BlackMode;

    iget-object v0, v0, Lde/luca/youtubeskip/BlackMode;->onUserDismiss:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 100
    :cond_0
    :goto_0
    return v6

    .line 96
    :cond_1
    iput-wide v0, p0, Lde/luca/youtubeskip/BlackMode$1;->lastTap:J

    .line 97
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$1;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v0}, Lde/luca/youtubeskip/BlackMode;->access$000(Lde/luca/youtubeskip/BlackMode;)V

    goto :goto_0
.end method
