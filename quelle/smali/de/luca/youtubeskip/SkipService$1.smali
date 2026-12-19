.class Lde/luca/youtubeskip/SkipService$1;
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
    .line 77
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$1;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 80
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$1;->this$0:Lde/luca/youtubeskip/SkipService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/luca/youtubeskip/SkipService;->access$002(Lde/luca/youtubeskip/SkipService;Z)Z

    .line 81
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$1;->this$0:Lde/luca/youtubeskip/SkipService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/luca/youtubeskip/SkipService;->access$100(Lde/luca/youtubeskip/SkipService;Z)V

    .line 82
    return-void
.end method
