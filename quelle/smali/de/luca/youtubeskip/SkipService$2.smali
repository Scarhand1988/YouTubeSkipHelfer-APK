.class Lde/luca/youtubeskip/SkipService$2;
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
    .line 86
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$2;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 89
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$2;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$200(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/AdMuter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$2;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$200(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/AdMuter;

    move-result-object v0

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 92
    :cond_0
    :goto_0
    return-void

    .line 90
    :cond_1
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$2;->this$0:Lde/luca/youtubeskip/SkipService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/luca/youtubeskip/SkipService;->access$100(Lde/luca/youtubeskip/SkipService;Z)V

    .line 91
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$2;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$300(Lde/luca/youtubeskip/SkipService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method
