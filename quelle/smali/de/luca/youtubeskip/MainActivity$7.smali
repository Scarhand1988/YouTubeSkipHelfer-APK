.class Lde/luca/youtubeskip/MainActivity$7;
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
    .line 323
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$7;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .prologue
    .line 326
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$7;->this$0:Lde/luca/youtubeskip/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lde/luca/youtubeskip/MainActivity;->access$400(Lde/luca/youtubeskip/MainActivity;Landroid/content/Intent;)V

    .line 327
    return-void
.end method
