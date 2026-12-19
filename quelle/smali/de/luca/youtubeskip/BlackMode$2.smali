.class Lde/luca/youtubeskip/BlackMode$2;
.super Ljava/lang/Object;
.source "BlackMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/luca/youtubeskip/BlackMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/BlackMode;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/BlackMode;)V
    .locals 0

    .prologue
    .line 140
    iput-object p1, p0, Lde/luca/youtubeskip/BlackMode$2;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 143
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$2;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v0}, Lde/luca/youtubeskip/BlackMode;->access$100(Lde/luca/youtubeskip/BlackMode;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode$2;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v0}, Lde/luca/youtubeskip/BlackMode;->access$100(Lde/luca/youtubeskip/BlackMode;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 144
    :cond_0
    return-void
.end method
