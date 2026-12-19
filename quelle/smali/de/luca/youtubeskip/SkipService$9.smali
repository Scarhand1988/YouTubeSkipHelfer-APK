.class Lde/luca/youtubeskip/SkipService$9;
.super Ljava/lang/Object;
.source "SkipService.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$cb:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

.field final synthetic val$g:Landroid/accessibilityservice/GestureDescription;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/SkipService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 638
    iput-object p1, p0, Lde/luca/youtubeskip/SkipService$9;->this$0:Lde/luca/youtubeskip/SkipService;

    iput-object p2, p0, Lde/luca/youtubeskip/SkipService$9;->val$g:Landroid/accessibilityservice/GestureDescription;

    iput-object p3, p0, Lde/luca/youtubeskip/SkipService$9;->val$cb:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 641
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$9;->this$0:Lde/luca/youtubeskip/SkipService;

    iget-object v1, p0, Lde/luca/youtubeskip/SkipService$9;->val$g:Landroid/accessibilityservice/GestureDescription;

    iget-object v2, p0, Lde/luca/youtubeskip/SkipService$9;->val$cb:Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/luca/youtubeskip/SkipService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 642
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$9;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0, v4}, Lde/luca/youtubeskip/SkipService;->access$1302(Lde/luca/youtubeskip/SkipService;Z)Z

    .line 643
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$9;->this$0:Lde/luca/youtubeskip/SkipService;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;

    move-result-object v0

    invoke-virtual {v0, v4}, Lde/luca/youtubeskip/BlackMode;->setPassThrough(Z)V

    .line 645
    :cond_0
    return-void
.end method
