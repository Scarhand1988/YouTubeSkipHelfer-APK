.class final Lde/luca/youtubeskip/BlackMode;
.super Ljava/lang/Object;
.source "BlackMode.java"


# static fields
.field static final KEY_FAB:Ljava/lang/String; = "fab_enabled"


# instance fields
.field private black:Landroid/widget/FrameLayout;

.field private blackLp:Landroid/view/WindowManager$LayoutParams;

.field private fab:Landroid/widget/TextView;

.field private fabLp:Landroid/view/WindowManager$LayoutParams;

.field private final fadeHint:Ljava/lang/Runnable;

.field private final handler:Landroid/os/Handler;

.field private hint:Landroid/widget/TextView;

.field onFabClick:Ljava/lang/Runnable;

.field onUserDismiss:Ljava/lang/Runnable;

.field private final service:Landroid/accessibilityservice/AccessibilityService;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;)V
    .locals 2

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->handler:Landroid/os/Handler;

    .line 140
    new-instance v0, Lde/luca/youtubeskip/BlackMode$2;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/BlackMode$2;-><init>(Lde/luca/youtubeskip/BlackMode;)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fadeHint:Ljava/lang/Runnable;

    .line 42
    iput-object p1, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    .line 43
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/accessibilityservice/AccessibilityService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    .line 44
    return-void
.end method

.method static synthetic access$000(Lde/luca/youtubeskip/BlackMode;)V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Lde/luca/youtubeskip/BlackMode;->flashHint()V

    return-void
.end method

.method static synthetic access$100(Lde/luca/youtubeskip/BlackMode;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$200(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method static synthetic access$300(Lde/luca/youtubeskip/BlackMode;F)I
    .locals 1

    .prologue
    .line 27
    invoke-direct {p0, p1}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lde/luca/youtubeskip/BlackMode;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$500(Lde/luca/youtubeskip/BlackMode;)Landroid/view/WindowManager;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method static synthetic access$600(Lde/luca/youtubeskip/BlackMode;)Landroid/accessibilityservice/AccessibilityService;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .prologue
    .line 51
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private flashHint()V
    .locals 4

    .prologue
    .line 148
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 152
    :goto_0
    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 150
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->fadeHint:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->fadeHint:Ljava/lang/Runnable;

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private static overlayType()I
    .locals 1

    .prologue
    .line 55
    const/16 v0, 0x7f0

    return v0
.end method


# virtual methods
.method destroy()V
    .locals 2

    .prologue
    .line 254
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 255
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 256
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->hideFab()V

    .line 257
    return-void
.end method

.method hideBlack()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 130
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    if-nez v0, :cond_1

    .line 138
    :cond_0
    :goto_0
    return-void

    .line 132
    :cond_1
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    :goto_1
    iput-object v2, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    .line 136
    iput-object v2, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    .line 137
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 133
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method hideFab()V
    .locals 2

    .prologue
    .line 245
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 251
    :goto_0
    return-void

    .line 247
    :cond_0
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 250
    :goto_1
    const/4 v0, 0x0

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    goto :goto_0

    .line 248
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method isBlack()Z
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method setPassThrough(Z)V
    .locals 3

    .prologue
    .line 159
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_1

    .line 166
    :cond_0
    :goto_0
    return-void

    .line 160
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 163
    :goto_1
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 164
    :catch_0
    move-exception v0

    goto :goto_0

    .line 161
    :cond_2
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit8 v1, v1, -0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_1
.end method

.method showBlack()V
    .locals 1

    .prologue
    .line 71
    const-string v0, "Schwarz-Modus \u00b7 Doppeltippen zum Beenden"

    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/BlackMode;->showBlack(Ljava/lang/String;)V

    .line 72
    return-void
.end method

.method showBlack(Ljava/lang/String;)V
    .locals 6

    .prologue
    const/4 v4, -0x2

    const/16 v3, 0x5a

    const/4 v1, -0x1

    .line 75
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 127
    :goto_0
    return-void

    .line 76
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    .line 77
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 78
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    .line 79
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 82
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    invoke-direct {v0, v4, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 83
    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lde/luca/youtubeskip/BlackMode;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 85
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    new-instance v2, Lde/luca/youtubeskip/BlackMode$1;

    invoke-direct {v2, p0}, Lde/luca/youtubeskip/BlackMode$1;-><init>(Lde/luca/youtubeskip/BlackMode;)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 104
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    .line 107
    invoke-static {}, Lde/luca/youtubeskip/BlackMode;->overlayType()I

    move-result v3

    const/16 v4, 0x388

    move v2, v1

    move v5, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    .line 113
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 114
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x3c23d70a    # 0.01f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    .line 116
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 120
    :cond_1
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->blackLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 125
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 126
    :cond_2
    invoke-direct {p0}, Lde/luca/youtubeskip/BlackMode;->flashHint()V

    goto/16 :goto_0

    .line 121
    :catch_0
    move-exception v0

    .line 122
    const/4 v0, 0x0

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->black:Landroid/widget/FrameLayout;

    goto/16 :goto_0
.end method

.method showFab()V
    .locals 8

    .prologue
    const/16 v4, 0x11

    const/4 v7, 0x0

    const/high16 v6, 0x42300000    # 44.0f

    .line 171
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 242
    :cond_0
    :goto_0
    return-void

    .line 175
    :cond_1
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    .line 176
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const-string v1, "\u263e"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 178
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 180
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 181
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 182
    const/16 v1, 0x96

    const/16 v2, 0xb

    const/16 v3, 0x22

    invoke-static {v1, v4, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 183
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v1

    const/16 v2, 0xaa

    const/16 v3, 0xff

    const/16 v4, 0x45

    const/16 v5, 0x58

    invoke-static {v2, v3, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 184
    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 185
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const-string v1, "Schwarz-Modus einschalten"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 187
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v1

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v2

    invoke-static {}, Lde/luca/youtubeskip/BlackMode;->overlayType()I

    move-result v3

    const/16 v4, 0x108

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    .line 191
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800035

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 192
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 193
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->service:Landroid/accessibilityservice/AccessibilityService;

    const-string v2, "stats"

    invoke-virtual {v1, v2, v7}, Landroid/accessibilityservice/AccessibilityService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "fab_y"

    const/high16 v3, 0x435c0000    # 220.0f

    .line 194
    invoke-direct {p0, v3}, Lde/luca/youtubeskip/BlackMode;->dp(F)I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 196
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    new-instance v1, Lde/luca/youtubeskip/BlackMode$3;

    invoke-direct {v1, p0}, Lde/luca/youtubeskip/BlackMode$3;-><init>(Lde/luca/youtubeskip/BlackMode;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 236
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    iget-object v2, p0, Lde/luca/youtubeskip/BlackMode;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 241
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_0

    .line 237
    :catch_0
    move-exception v0

    .line 238
    const/4 v0, 0x0

    iput-object v0, p0, Lde/luca/youtubeskip/BlackMode;->fab:Landroid/widget/TextView;

    goto/16 :goto_0
.end method

.method toggle()V
    .locals 1

    .prologue
    .line 61
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 63
    :goto_0
    return-void

    .line 62
    :cond_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackMode;->showBlack()V

    goto :goto_0
.end method
