.class Lde/luca/youtubeskip/SkipService$3;
.super Ljava/lang/Object;
.source "SkipService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/luca/youtubeskip/SkipService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/SkipService;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/SkipService;)V
    .locals 0

    .prologue
    .line 100
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 103
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$400(Lde/luca/youtubeskip/SkipService;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 105
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$500(Lde/luca/youtubeskip/SkipService;)V

    .line 129
    :goto_0
    return-void

    .line 108
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$600(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/SkipService$Yt;

    move-result-object v0

    .line 109
    if-nez v0, :cond_1

    .line 110
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$500(Lde/luca/youtubeskip/SkipService;)V

    goto :goto_0

    .line 113
    :cond_1
    iget-boolean v1, v0, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    .line 114
    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService$Yt;->release()V

    .line 115
    if-eqz v1, :cond_3

    .line 116
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$700(Lde/luca/youtubeskip/SkipService;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$800(Lde/luca/youtubeskip/SkipService;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->showFab()V

    .line 118
    :goto_1
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$300(Lde/luca/youtubeskip/SkipService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 117
    :cond_2
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideFab()V

    goto :goto_1

    .line 120
    :cond_3
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideFab()V

    .line 121
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 122
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 123
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$200(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/AdMuter;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$200(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/AdMuter;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->onBlackDismissed()V

    .line 124
    :cond_4
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 126
    :cond_5
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/luca/youtubeskip/SkipService;->access$100(Lde/luca/youtubeskip/SkipService;Z)V

    .line 127
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$3;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$300(Lde/luca/youtubeskip/SkipService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_0
.end method
