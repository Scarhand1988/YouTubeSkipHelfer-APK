.class Lde/luca/youtubeskip/MainActivity$4;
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
    .line 268
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$4;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 271
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$4;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v0}, Lde/luca/youtubeskip/DiagLog;->read(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 273
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$4;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v1, "Protokoll ist leer"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 280
    :goto_0
    return-void

    .line 276
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$4;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v2, "clipboard"

    .line 277
    invoke-virtual {v0, v2}, Lde/luca/youtubeskip/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 278
    const-string v2, "Skip-Helfer Diagnose"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 279
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$4;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v1, "Protokoll kopiert"

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method
