.class Lde/luca/youtubeskip/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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
    .line 221
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$2;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .prologue
    .line 224
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$2;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v1, "stats"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fab_enabled"

    .line 225
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 226
    return-void
.end method
