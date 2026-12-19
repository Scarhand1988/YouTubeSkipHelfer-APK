.class Lde/luca/youtubeskip/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/MainActivity;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/MainActivity;)V
    .locals 0

    .prologue
    .line 284
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$5;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 287
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$5;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v0}, Lde/luca/youtubeskip/DiagLog;->clear(Landroid/content/Context;)V

    .line 288
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$5;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v0}, Lde/luca/youtubeskip/MainActivity;->access$300(Lde/luca/youtubeskip/MainActivity;)V

    .line 289
    return-void
.end method
