.class Lde/luca/youtubeskip/MainActivity$6;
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
    .line 314
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$6;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 317
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$6;->this$0:Lde/luca/youtubeskip/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/luca/youtubeskip/MainActivity$6;->this$0:Lde/luca/youtubeskip/MainActivity;

    .line 318
    invoke-virtual {v4}, Lde/luca/youtubeskip/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 317
    invoke-static {v0, v1}, Lde/luca/youtubeskip/MainActivity;->access$400(Lde/luca/youtubeskip/MainActivity;Landroid/content/Intent;)V

    .line 319
    return-void
.end method
