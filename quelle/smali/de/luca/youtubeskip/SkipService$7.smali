.class Lde/luca/youtubeskip/SkipService$7;
.super Ljava/lang/Object;
.source "SkipService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/SkipService;->toggleBlackFromTile()V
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
    .line 226
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$7;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 229
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$7;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService;->toggleBlack()Z

    .line 230
    return-void
.end method
