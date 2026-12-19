.class Lde/luca/youtubeskip/BlackMode$3;
.super Ljava/lang/Object;
.source "BlackMode.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/BlackMode;->showFab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downY:F

.field moved:Z

.field startY:I

.field final synthetic this$0:Lde/luca/youtubeskip/BlackMode;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/BlackMode;)V
    .locals 0

    .prologue
    .line 196
    iput-object p1, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 203
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    move v0, v1

    .line 231
    :cond_0
    :goto_0
    return v0

    .line 205
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, p0, Lde/luca/youtubeskip/BlackMode$3;->downY:F

    .line 206
    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v2}, Lde/luca/youtubeskip/BlackMode;->access$200(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v2, p0, Lde/luca/youtubeskip/BlackMode$3;->startY:I

    .line 207
    iput-boolean v1, p0, Lde/luca/youtubeskip/BlackMode$3;->moved:Z

    goto :goto_0

    .line 210
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lde/luca/youtubeskip/BlackMode$3;->downY:F

    sub-float/2addr v2, v3

    .line 211
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget-object v4, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lde/luca/youtubeskip/BlackMode;->access$300(Lde/luca/youtubeskip/BlackMode;F)I

    move-result v4

    int-to-float v4, v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    iput-boolean v0, p0, Lde/luca/youtubeskip/BlackMode$3;->moved:Z

    .line 212
    :cond_1
    iget-boolean v3, p0, Lde/luca/youtubeskip/BlackMode$3;->moved:Z

    if-eqz v3, :cond_0

    .line 213
    iget-object v3, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v3}, Lde/luca/youtubeskip/BlackMode;->access$200(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v4, p0, Lde/luca/youtubeskip/BlackMode$3;->startY:I

    float-to-int v2, v2

    add-int/2addr v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 215
    :try_start_0
    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v1}, Lde/luca/youtubeskip/BlackMode;->access$500(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v2}, Lde/luca/youtubeskip/BlackMode;->access$400(Lde/luca/youtubeskip/BlackMode;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v3}, Lde/luca/youtubeskip/BlackMode;->access$200(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 216
    :catch_0
    move-exception v1

    goto :goto_0

    .line 221
    :pswitch_2
    iget-boolean v2, p0, Lde/luca/youtubeskip/BlackMode$3;->moved:Z

    if-eqz v2, :cond_2

    .line 222
    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v2}, Lde/luca/youtubeskip/BlackMode;->access$600(Lde/luca/youtubeskip/BlackMode;)Landroid/accessibilityservice/AccessibilityService;

    move-result-object v2

    const-string v3, "stats"

    invoke-virtual {v2, v3, v1}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 223
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "fab_y"

    iget-object v3, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-static {v3}, Lde/luca/youtubeskip/BlackMode;->access$200(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 224
    :cond_2
    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    iget-object v1, v1, Lde/luca/youtubeskip/BlackMode;->onFabClick:Ljava/lang/Runnable;

    if-eqz v1, :cond_3

    .line 225
    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    iget-object v1, v1, Lde/luca/youtubeskip/BlackMode;->onFabClick:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_0

    .line 227
    :cond_3
    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode$3;->this$0:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v1}, Lde/luca/youtubeskip/BlackMode;->showBlack()V

    goto/16 :goto_0

    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
