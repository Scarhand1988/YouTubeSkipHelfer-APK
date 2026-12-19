.class Lde/luca/youtubeskip/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/MainActivity;->prefSwitch(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Switch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/MainActivity;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 368
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$9;->this$0:Lde/luca/youtubeskip/MainActivity;

    iput-object p2, p0, Lde/luca/youtubeskip/MainActivity$9;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .prologue
    .line 371
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity$9;->this$0:Lde/luca/youtubeskip/MainActivity;

    const-string v1, "stats"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lde/luca/youtubeskip/MainActivity$9;->val$key:Ljava/lang/String;

    .line 372
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 373
    return-void
.end method
