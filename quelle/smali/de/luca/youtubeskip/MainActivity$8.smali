.class Lde/luca/youtubeskip/MainActivity$8;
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
    .line 331
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$8;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 334
    const/4 v0, 0x0

    .line 335
    sget-object v2, Lde/luca/youtubeskip/SkipService;->YT_PACKAGES:[Ljava/lang/String;

    array-length v3, v2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    .line 336
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$8;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-virtual {v0}, Lde/luca/youtubeskip/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 337
    if-nez v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$8;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-virtual {v0}, Lde/luca/youtubeskip/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 338
    :cond_0
    if-eqz v0, :cond_2

    .line 340
    :cond_1
    if-nez v0, :cond_3

    .line 341
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$8;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v1, "YouTube ist nicht installiert"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 342
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 346
    :goto_1
    return-void

    .line 335
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 344
    :cond_3
    iget-object v1, p0, Lde/luca/youtubeskip/MainActivity$8;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v1, v0}, Lde/luca/youtubeskip/MainActivity;->access$400(Lde/luca/youtubeskip/MainActivity;Landroid/content/Intent;)V

    goto :goto_1
.end method
