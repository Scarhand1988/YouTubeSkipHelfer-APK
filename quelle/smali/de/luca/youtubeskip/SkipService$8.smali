.class Lde/luca/youtubeskip/SkipService$8;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "SkipService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/SkipService;->trySkip(Landroid/view/accessibility/AccessibilityNodeInfo;JLde/luca/youtubeskip/SkipService$Yt;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/SkipService;

.field final synthetic val$black:Z


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/SkipService;Z)V
    .locals 0

    .prologue
    .line 621
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$8;->this$0:Lde/luca/youtubeskip/SkipService;

    iput-boolean p2, p0, Lde/luca/youtubeskip/SkipService$8;->val$black:Z

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method

.method private done()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 633
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$8;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0, v1}, Lde/luca/youtubeskip/SkipService;->access$1302(Lde/luca/youtubeskip/SkipService;Z)Z

    .line 634
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService$8;->val$black:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$8;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/luca/youtubeskip/BlackMode;->setPassThrough(Z)V

    .line 635
    :cond_0
    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 0

    .prologue
    .line 629
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService$8;->done()V

    .line 630
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 0

    .prologue
    .line 624
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService$8;->done()V

    .line 625
    return-void
.end method
