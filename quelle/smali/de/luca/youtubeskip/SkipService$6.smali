.class Lde/luca/youtubeskip/SkipService$6;
.super Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;
.source "SkipService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/SkipService;->onServiceConnected()V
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
    .line 166
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$6;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onClicked(Landroid/accessibilityservice/AccessibilityButtonController;)V
    .locals 1

    .prologue
    .line 169
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$6;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService;->toggleBlack()Z

    .line 170
    return-void
.end method
