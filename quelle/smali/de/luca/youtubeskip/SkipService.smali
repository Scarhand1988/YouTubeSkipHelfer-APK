.class public Lde/luca/youtubeskip/SkipService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "SkipService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/luca/youtubeskip/SkipService$Yt;,
        Lde/luca/youtubeskip/SkipService$FullResult;
    }
.end annotation


# static fields
.field private static final COOLDOWN_MS:J = 0x4b0L

.field private static final EVENT_THROTTLE_MS:J = 0x64L

.field private static final FULL_SCAN_DIAG_MS:J = 0x3e8L

.field private static final FULL_SCAN_MS:J = 0x2bcL

.field private static final ID_AD_HOLD_MS:J = 0xdacL

.field static final KEY_SKIPS:Ljava/lang/String; = "skips"

.field private static final MAX_NODES:I = 0x5dc

.field static final PREFS:Ljava/lang/String; = "stats"

.field static final YOUTUBE:Ljava/lang/String; = "com.google.android.youtube"

.field static final YT_PACKAGES:[Ljava/lang/String;

.field static volatile instance:Lde/luca/youtubeskip/SkipService;


# instance fields
.field private adMuter:Lde/luca/youtubeskip/AdMuter;

.field private final adPoll:Ljava/lang/Runnable;

.field private blackMode:Lde/luca/youtubeskip/BlackMode;

.field private gesturePending:Z

.field private final handler:Landroid/os/Handler;

.field private lastClick:J

.field private lastDiagDump:J

.field private lastDiagText:Ljava/lang/String;

.field private lastFullScan:J

.field private lastIdAd:J

.field private lastScan:J

.field private power:Landroid/os/PowerManager;

.field private scanQueued:Z

.field private final scanRunnable:Ljava/lang/Runnable;

.field private tv:Z

.field private final watchdog:Ljava/lang/Runnable;

.field private watching:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 39
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "com.google.android.youtube"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "com.amazon.firetv.youtube"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "com.google.android.youtube.tv"

    aput-object v2, v0, v1

    sput-object v0, Lde/luca/youtubeskip/SkipService;->YT_PACKAGES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    .line 35
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    .line 75
    const-string v0, ""

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->lastDiagText:Ljava/lang/String;

    .line 77
    new-instance v0, Lde/luca/youtubeskip/SkipService$1;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/SkipService$1;-><init>(Lde/luca/youtubeskip/SkipService;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->scanRunnable:Ljava/lang/Runnable;

    .line 86
    new-instance v0, Lde/luca/youtubeskip/SkipService$2;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/SkipService$2;-><init>(Lde/luca/youtubeskip/SkipService;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->adPoll:Ljava/lang/Runnable;

    .line 100
    new-instance v0, Lde/luca/youtubeskip/SkipService$3;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/SkipService$3;-><init>(Lde/luca/youtubeskip/SkipService;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->watchdog:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$002(Lde/luca/youtubeskip/SkipService;Z)Z
    .locals 0

    .prologue
    .line 35
    iput-boolean p1, p0, Lde/luca/youtubeskip/SkipService;->scanQueued:Z

    return p1
.end method

.method static synthetic access$100(Lde/luca/youtubeskip/SkipService;Z)V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lde/luca/youtubeskip/SkipService;->scan(Z)V

    return-void
.end method

.method static synthetic access$1000(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 0

    .prologue
    .line 35
    invoke-static {p0}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return-void
.end method

.method static synthetic access$1302(Lde/luca/youtubeskip/SkipService;Z)Z
    .locals 0

    .prologue
    .line 35
    iput-boolean p1, p0, Lde/luca/youtubeskip/SkipService;->gesturePending:Z

    return p1
.end method

.method static synthetic access$200(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/AdMuter;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    return-object v0
.end method

.method static synthetic access$300(Lde/luca/youtubeskip/SkipService;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(Lde/luca/youtubeskip/SkipService;)Z
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->screenOn()Z

    move-result v0

    return v0
.end method

.method static synthetic access$500(Lde/luca/youtubeskip/SkipService;)V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->releaseAll()V

    return-void
.end method

.method static synthetic access$600(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/SkipService$Yt;
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->locateYouTube()Lde/luca/youtubeskip/SkipService$Yt;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Lde/luca/youtubeskip/SkipService;)Z
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->fabEnabled()Z

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lde/luca/youtubeskip/SkipService;)Z
    .locals 1

    .prologue
    .line 35
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    return v0
.end method

.method static synthetic access$900(Lde/luca/youtubeskip/SkipService;)Lde/luca/youtubeskip/BlackMode;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    return-object v0
.end method

.method private static cut(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 4

    .prologue
    const/16 v3, 0x3c

    .line 534
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 535
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v3, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private static describe(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 5

    .prologue
    const/16 v4, 0x20

    .line 512
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "  \u2022 "

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 513
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "Text=\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lde/luca/youtubeskip/SkipService;->cut(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 515
    const-string v0, "Beschr=\""

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lde/luca/youtubeskip/SkipService;->cut(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    :cond_1
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    .line 518
    if-eqz v0, :cond_3

    .line 519
    const-string v2, ":id/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 520
    const-string v3, "ID="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-ltz v2, :cond_2

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 522
    :cond_3
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    .line 523
    if-eqz v0, :cond_4

    .line 524
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 525
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 527
    :cond_4
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "sichtbar"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, " klickbar"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 529
    :cond_5
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, " inaktiv"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 527
    :cond_7
    const-string v0, "unsichtbar"

    goto :goto_0
.end method

.method private diagDump(Lde/luca/youtubeskip/SkipService$Yt;Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/luca/youtubeskip/SkipService$Yt;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/16 v5, 0xa

    .line 539
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 555
    :cond_0
    :goto_0
    return-void

    .line 540
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 541
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 542
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 543
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 544
    const-string v4, "  Elemente:"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 546
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 547
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 549
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lde/luca/youtubeskip/SkipService;->lastDiagText:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-wide v6, p0, Lde/luca/youtubeskip/SkipService;->lastDiagDump:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x3a98

    cmp-long v0, v6, v8

    if-ltz v0, :cond_0

    .line 550
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->lastDiagText:Ljava/lang/String;

    .line 551
    iput-wide v4, p0, Lde/luca/youtubeskip/SkipService;->lastDiagDump:J

    .line 552
    iget-boolean v0, p1, Lde/luca/youtubeskip/SkipService$Yt;->pip:Z

    if-eqz v0, :cond_5

    const-string v0, "kleines Fenster"

    .line 553
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "YouTube ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), Werbung aktiv="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    .line 554
    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ":\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 553
    invoke-static {p0, v0}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 552
    :cond_5
    iget-boolean v0, p1, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    if-eqz v0, :cond_6

    const-string v0, "vorne"

    goto :goto_2

    :cond_6
    const-string v0, "geteilt/hinten"

    goto :goto_2

    .line 554
    :cond_7
    const/4 v0, 0x0

    goto :goto_3
.end method

.method private ensureWatching()V
    .locals 2

    .prologue
    .line 260
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->watching:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-nez v0, :cond_1

    .line 263
    :cond_0
    :goto_0
    return-void

    .line 261
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->watching:Z

    .line 262
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/luca/youtubeskip/SkipService;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0
.end method

.method private fabEnabled()Z
    .locals 3

    .prologue
    .line 244
    const-string v0, "stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/luca/youtubeskip/SkipService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "fab_enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static find(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 451
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 455
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 457
    :goto_0
    return-object v0

    .line 452
    :catch_0
    move-exception v0

    .line 453
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    .line 456
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0
.end method

.method private fullScan(Landroid/view/accessibility/AccessibilityNodeInfo;ZLde/luca/youtubeskip/SkipService$Yt;JZLjava/util/List;)Lde/luca/youtubeskip/SkipService$FullResult;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            "Z",
            "Lde/luca/youtubeskip/SkipService$Yt;",
            "JZ",
            "Ljava/util/List",
            "<",
            "Landroid/view/accessibility/AccessibilityNodeInfo;",
            ">;)",
            "Lde/luca/youtubeskip/SkipService$FullResult;"
        }
    .end annotation

    .prologue
    .line 468
    new-instance v9, Lde/luca/youtubeskip/SkipService$FullResult;

    const/4 v3, 0x0

    invoke-direct {v9, v3}, Lde/luca/youtubeskip/SkipService$FullResult;-><init>(Lde/luca/youtubeskip/SkipService$1;)V

    .line 469
    move-object/from16 v0, p3

    iget-boolean v10, v0, Lde/luca/youtubeskip/SkipService$Yt;->pip:Z

    .line 470
    new-instance v11, Ljava/util/ArrayDeque;

    invoke-direct {v11}, Ljava/util/ArrayDeque;-><init>()V

    .line 471
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v4

    .line 472
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_1

    .line 473
    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v5

    .line 474
    if-eqz v5, :cond_0

    invoke-virtual {v11, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 472
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 476
    :cond_1
    const/4 v6, 0x0

    .line 477
    const/4 v5, 0x0

    .line 478
    if-eqz p6, :cond_9

    iget-boolean v3, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-eqz v3, :cond_9

    const/4 v3, 0x1

    move v4, v3

    :goto_1
    move v3, v6

    .line 479
    :goto_2
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_d

    add-int/lit8 v6, v3, 0x1

    const/16 v7, 0x5dc

    if-ge v3, v7, :cond_e

    .line 480
    invoke-virtual {v11}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 481
    move-object/from16 v0, p7

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 482
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    if-nez v7, :cond_2

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v7

    if-eqz v7, :cond_a

    :cond_2
    const/4 v7, 0x1

    move v8, v7

    .line 483
    :goto_3
    if-eqz v8, :cond_3

    add-int/lit8 v5, v5, 0x1

    .line 484
    :cond_3
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v12

    .line 485
    iget-boolean v7, v9, Lde/luca/youtubeskip/SkipService$FullResult;->idAd:Z

    if-nez v7, :cond_4

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-static {v12}, Lde/luca/youtubeskip/Labels;->isAdId(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    iput-boolean v7, v9, Lde/luca/youtubeskip/SkipService$FullResult;->idAd:Z

    .line 486
    :cond_4
    invoke-static {v3, v10}, Lde/luca/youtubeskip/SkipService;->matchesSkip(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 487
    const/4 v7, 0x1

    iput-boolean v7, v9, Lde/luca/youtubeskip/SkipService$FullResult;->skipFound:Z

    .line 488
    if-eqz p2, :cond_5

    move-wide/from16 v0, p4

    move-object/from16 v2, p3

    invoke-direct {p0, v3, v0, v1, v2}, Lde/luca/youtubeskip/SkipService;->trySkip(Landroid/view/accessibility/AccessibilityNodeInfo;JLde/luca/youtubeskip/SkipService$Yt;)Z

    move-result v7

    if-eqz v7, :cond_5

    const/16 p2, 0x0

    .line 490
    :cond_5
    if-eqz p6, :cond_7

    iget-object v7, v9, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v13

    if-eqz v4, :cond_b

    const/16 v7, 0x32

    :goto_4
    if-ge v13, v7, :cond_7

    .line 491
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v13

    invoke-static {v7, v13, v12}, Lde/luca/youtubeskip/Labels;->isDiagRelevant(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    if-eqz v4, :cond_7

    if-nez v8, :cond_6

    if-eqz v12, :cond_7

    .line 493
    :cond_6
    iget-object v7, v9, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    invoke-static {v3}, Lde/luca/youtubeskip/SkipService;->describe(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 495
    :cond_7
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v8

    .line 496
    const/4 v7, 0x0

    :goto_5
    if-ge v7, v8, :cond_c

    .line 497
    invoke-virtual {v3, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v12

    .line 498
    if-eqz v12, :cond_8

    invoke-virtual {v11, v12}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 496
    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 478
    :cond_9
    const/4 v3, 0x0

    move v4, v3

    goto/16 :goto_1

    .line 482
    :cond_a
    const/4 v7, 0x0

    move v8, v7

    goto :goto_3

    .line 490
    :cond_b
    const/16 v7, 0x19

    goto :goto_4

    :cond_c
    move v3, v6

    .line 500
    goto/16 :goto_2

    :cond_d
    move v6, v3

    .line 501
    :cond_e
    move-object/from16 v0, p7

    invoke-interface {v0, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 502
    if-eqz p6, :cond_10

    iget-boolean v3, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-nez v3, :cond_f

    iget-object v3, v9, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_10

    .line 503
    :cond_f
    iget-object v4, v9, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    const/4 v7, 0x0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  Elemente: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ", mit Text: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 504
    const/4 v3, 0x3

    if-gt v6, v3, :cond_11

    const-string v3, " (YouTube zeigt Bedienungshilfen fast nichts!)"

    :goto_6
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 503
    invoke-interface {v4, v7, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 506
    :cond_10
    return-object v9

    .line 504
    :cond_11
    const-string v3, ""

    goto :goto_6
.end method

.method static isTv(Landroid/content/Context;)Z
    .locals 2

    .prologue
    .line 274
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 275
    const-string v1, "amazon.hardware.fire_tv"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "android.software.leanback"

    .line 276
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 275
    :goto_0
    return v0

    .line 276
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static isYouTube(Ljava/lang/CharSequence;)Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 266
    if-nez p0, :cond_1

    .line 270
    :cond_0
    :goto_0
    return v0

    .line 267
    :cond_1
    sget-object v2, Lde/luca/youtubeskip/SkipService;->YT_PACKAGES:[Ljava/lang/String;

    array-length v3, v2

    move v1, v0

    :goto_1
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    .line 268
    invoke-virtual {v4, p0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    .line 267
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private isYouTubeOnTop()Z
    .locals 2

    .prologue
    .line 294
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->locateYouTube()Lde/luca/youtubeskip/SkipService$Yt;

    move-result-object v1

    .line 295
    if-nez v1, :cond_0

    const/4 v0, 0x0

    .line 298
    :goto_0
    return v0

    .line 296
    :cond_0
    iget-boolean v0, v1, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    .line 297
    invoke-virtual {v1}, Lde/luca/youtubeskip/SkipService$Yt;->release()V

    goto :goto_0
.end method

.method private locateYouTube()Lde/luca/youtubeskip/SkipService$Yt;
    .locals 10

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 303
    .line 305
    :try_start_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getWindows()Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    move-object v5, v0

    .line 308
    :goto_0
    if-eqz v5, :cond_0

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 309
    :cond_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 310
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->isYouTube(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 311
    new-instance v0, Lde/luca/youtubeskip/SkipService$Yt;

    invoke-direct {v0, v4}, Lde/luca/youtubeskip/SkipService$Yt;-><init>(Lde/luca/youtubeskip/SkipService$1;)V

    .line 312
    iput-object v1, v0, Lde/luca/youtubeskip/SkipService$Yt;->root:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 313
    iput-boolean v2, v0, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    .line 347
    :goto_1
    return-object v0

    .line 306
    :catch_0
    move-exception v0

    move-object v5, v4

    goto :goto_0

    .line 316
    :cond_1
    invoke-static {v1}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    move-object v0, v4

    .line 317
    goto :goto_1

    .line 321
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 322
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v1, v2

    :cond_3
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 323
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v8

    .line 324
    const/4 v9, 0x3

    if-eq v8, v9, :cond_4

    const/4 v9, 0x2

    if-eq v8, v9, :cond_4

    const/4 v9, 0x5

    if-ne v8, v9, :cond_5

    .line 327
    :cond_4
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    .line 328
    invoke-virtual {v0, v8}, Landroid/view/accessibility/AccessibilityWindowInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 329
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 332
    :cond_5
    if-ne v8, v2, :cond_3

    .line 333
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->isInPictureInPictureMode()Z

    move-result v8

    .line 334
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9

    .line 335
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->isYouTube(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 336
    new-instance v0, Lde/luca/youtubeskip/SkipService$Yt;

    invoke-direct {v0, v4}, Lde/luca/youtubeskip/SkipService$Yt;-><init>(Lde/luca/youtubeskip/SkipService$1;)V

    .line 337
    iput-object v9, v0, Lde/luca/youtubeskip/SkipService$Yt;->root:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 338
    iput-boolean v8, v0, Lde/luca/youtubeskip/SkipService$Yt;->pip:Z

    .line 339
    if-eqz v1, :cond_6

    if-nez v8, :cond_6

    :goto_3
    iput-boolean v2, v0, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    .line 340
    iget-object v1, v0, Lde/luca/youtubeskip/SkipService$Yt;->covers:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 346
    :goto_4
    invoke-static {v5}, Lde/luca/youtubeskip/SkipService;->recycleWindows(Ljava/util/List;)V

    goto :goto_1

    :cond_6
    move v2, v3

    .line 339
    goto :goto_3

    .line 343
    :cond_7
    invoke-static {v9}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 344
    if-nez v8, :cond_8

    move v0, v3

    :goto_5
    move v1, v0

    .line 345
    goto :goto_2

    :cond_8
    move v0, v1

    goto :goto_5

    :cond_9
    move-object v0, v4

    goto :goto_4
.end method

.method private static matchesSkip(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z
    .locals 1

    .prologue
    .line 561
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/Labels;->isSkipLabel(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 562
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/Labels;->isSkipLabel(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 563
    :cond_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 561
    :goto_0
    return v0

    .line 563
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private onSkipped(JLjava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 9

    .prologue
    .line 656
    iput-wide p1, p0, Lde/luca/youtubeskip/SkipService;->lastClick:J

    .line 657
    const-string v0, "stats"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/luca/youtubeskip/SkipService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 658
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "skips"

    const-string v3, "skips"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 659
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u00dcBERSPRUNGEN per "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p4}, Lde/luca/youtubeskip/SkipService;->describe(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 660
    return-void
.end method

.method private static recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    .prologue
    .line 667
    if-eqz p0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    .line 672
    :cond_0
    :goto_0
    return-void

    .line 669
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 670
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static recycleWindows(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/view/accessibility/AccessibilityWindowInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 676
    if-eqz p0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    .line 683
    :cond_0
    return-void

    .line 677
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 679
    :try_start_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityWindowInfo;->recycle()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 680
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private releaseAll()V
    .locals 2

    .prologue
    .line 191
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/luca/youtubeskip/SkipService;->adPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 192
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lde/luca/youtubeskip/SkipService;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 193
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->stop()V

    .line 194
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-eqz v0, :cond_1

    .line 195
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 196
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideFab()V

    .line 198
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->watching:Z

    .line 199
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 200
    return-void
.end method

.method private requestScan()V
    .locals 6

    .prologue
    .line 366
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->scanQueued:Z

    if-eqz v0, :cond_0

    .line 370
    :goto_0
    return-void

    .line 367
    :cond_0
    const-wide/16 v0, 0x0

    iget-wide v2, p0, Lde/luca/youtubeskip/SkipService;->lastScan:J

    const-wide/16 v4, 0x64

    add-long/2addr v2, v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 368
    const/4 v2, 0x1

    iput-boolean v2, p0, Lde/luca/youtubeskip/SkipService;->scanQueued:Z

    .line 369
    iget-object v2, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lde/luca/youtubeskip/SkipService;->scanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private scan(Z)V
    .locals 18

    .prologue
    .line 375
    invoke-direct/range {p0 .. p0}, Lde/luca/youtubeskip/SkipService;->screenOn()Z

    move-result v2

    if-nez v2, :cond_1

    .line 376
    invoke-direct/range {p0 .. p0}, Lde/luca/youtubeskip/SkipService;->releaseAll()V

    .line 445
    :cond_0
    :goto_0
    return-void

    .line 379
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 380
    move-object/from16 v0, p0

    iput-wide v6, v0, Lde/luca/youtubeskip/SkipService;->lastScan:J

    .line 381
    if-eqz p1, :cond_5

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lde/luca/youtubeskip/SkipService;->gesturePending:Z

    if-nez v2, :cond_5

    move-object/from16 v0, p0

    iget-wide v2, v0, Lde/luca/youtubeskip/SkipService;->lastClick:J

    sub-long v2, v6, v2

    const-wide/16 v4, 0x4b0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_5

    const/4 v2, 0x1

    .line 382
    :goto_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v3, :cond_6

    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v3}, Lde/luca/youtubeskip/AdMuter;->enabled()Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    move v14, v3

    .line 383
    :goto_2
    if-nez v14, :cond_2

    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v3, :cond_2

    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v3}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 385
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v3}, Lde/luca/youtubeskip/AdMuter;->stop()V

    .line 386
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    move-object/from16 v0, p0

    iget-object v4, v0, Lde/luca/youtubeskip/SkipService;->adPoll:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 387
    invoke-virtual/range {p0 .. p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 389
    :cond_2
    invoke-static/range {p0 .. p0}, Lde/luca/youtubeskip/DiagLog;->enabled(Landroid/content/Context;)Z

    move-result v8

    .line 391
    invoke-direct/range {p0 .. p0}, Lde/luca/youtubeskip/SkipService;->locateYouTube()Lde/luca/youtubeskip/SkipService$Yt;

    move-result-object v5

    .line 392
    if-eqz v5, :cond_0

    .line 393
    iget-object v3, v5, Lde/luca/youtubeskip/SkipService$Yt;->root:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 394
    move-object/from16 v0, p0

    iget-object v4, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v4, :cond_3

    move-object/from16 v0, p0

    iget-object v9, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    iget-boolean v4, v5, Lde/luca/youtubeskip/SkipService$Yt;->top:Z

    if-eqz v4, :cond_7

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-nez v4, :cond_7

    const/4 v4, 0x1

    :goto_3
    invoke-virtual {v9, v4}, Lde/luca/youtubeskip/AdMuter;->setBlackAllowed(Z)V

    .line 396
    :cond_3
    const/4 v10, 0x0

    .line 397
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 400
    :try_start_0
    sget-object v12, Lde/luca/youtubeskip/Labels;->SKIP_QUERIES:[Ljava/lang/String;

    array-length v13, v12

    const/4 v11, 0x0

    move v4, v2

    :goto_4
    if-ge v11, v13, :cond_9

    aget-object v2, v12, v11

    .line 401
    invoke-static {v3, v2, v9}, Lde/luca/youtubeskip/SkipService;->find(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 402
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_4
    :goto_5
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 403
    iget-boolean v0, v5, Lde/luca/youtubeskip/SkipService$Yt;->pip:Z

    move/from16 v16, v0

    move/from16 v0, v16

    invoke-static {v2, v0}, Lde/luca/youtubeskip/SkipService;->matchesSkip(Landroid/view/accessibility/AccessibilityNodeInfo;Z)Z

    move-result v16

    if-eqz v16, :cond_4

    .line 404
    const/4 v10, 0x1

    .line 405
    if-eqz v4, :cond_17

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v6, v7, v5}, Lde/luca/youtubeskip/SkipService;->trySkip(Landroid/view/accessibility/AccessibilityNodeInfo;JLde/luca/youtubeskip/SkipService$Yt;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x0

    :goto_6
    move v4, v2

    .line 406
    goto :goto_5

    .line 381
    :cond_5
    const/4 v2, 0x0

    goto/16 :goto_1

    .line 382
    :cond_6
    const/4 v3, 0x0

    move v14, v3

    goto/16 :goto_2

    .line 394
    :cond_7
    const/4 v4, 0x0

    goto :goto_3

    .line 400
    :cond_8
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto :goto_4

    .line 409
    :cond_9
    if-eqz v14, :cond_c

    if-nez v10, :cond_c

    .line 411
    sget-object v12, Lde/luca/youtubeskip/Labels;->AD_QUERIES:[Ljava/lang/String;

    array-length v13, v12

    const/4 v2, 0x0

    move v11, v2

    :goto_7
    if-ge v11, v13, :cond_c

    aget-object v2, v12, v11

    .line 412
    invoke-static {v3, v2, v9}, Lde/luca/youtubeskip/SkipService;->find(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :cond_a
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 413
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v16

    if-eqz v16, :cond_a

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lde/luca/youtubeskip/Labels;->isAdText(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_b

    .line 414
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Lde/luca/youtubeskip/Labels;->isAdText(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 415
    :cond_b
    const/4 v10, 0x1

    .line 422
    :cond_c
    if-eqz v8, :cond_10

    const-wide/16 v12, 0x3e8

    .line 423
    :goto_8
    move-object/from16 v0, p0

    iget-wide v0, v0, Lde/luca/youtubeskip/SkipService;->lastFullScan:J

    move-wide/from16 v16, v0

    sub-long v16, v6, v16

    cmp-long v2, v16, v12

    if-ltz v2, :cond_16

    .line 424
    move-object/from16 v0, p0

    iput-wide v6, v0, Lde/luca/youtubeskip/SkipService;->lastFullScan:J

    move-object/from16 v2, p0

    .line 425
    invoke-direct/range {v2 .. v9}, Lde/luca/youtubeskip/SkipService;->fullScan(Landroid/view/accessibility/AccessibilityNodeInfo;ZLde/luca/youtubeskip/SkipService$Yt;JZLjava/util/List;)Lde/luca/youtubeskip/SkipService$FullResult;

    move-result-object v3

    .line 426
    iget-boolean v2, v3, Lde/luca/youtubeskip/SkipService$FullResult;->idAd:Z

    if-eqz v2, :cond_d

    move-object/from16 v0, p0

    iput-wide v6, v0, Lde/luca/youtubeskip/SkipService;->lastIdAd:J

    .line 427
    :cond_d
    iget-boolean v2, v3, Lde/luca/youtubeskip/SkipService$FullResult;->skipFound:Z

    if-eqz v2, :cond_15

    const/4 v2, 0x1

    .line 428
    :goto_9
    if-eqz v8, :cond_e

    iget-object v3, v3, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v3}, Lde/luca/youtubeskip/SkipService;->diagDump(Lde/luca/youtubeskip/SkipService$Yt;Ljava/util/List;)V

    .line 430
    :cond_e
    :goto_a
    if-eqz v14, :cond_14

    move-object/from16 v0, p0

    iget-wide v10, v0, Lde/luca/youtubeskip/SkipService;->lastIdAd:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v6, v10

    const-wide/16 v10, 0xdac

    cmp-long v3, v6, v10

    if-gez v3, :cond_14

    const/4 v2, 0x1

    move v3, v2

    .line 432
    :goto_b
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v2}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_c

    .line 411
    :cond_f
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto/16 :goto_7

    .line 422
    :cond_10
    const-wide/16 v12, 0x2bc

    goto :goto_8

    .line 433
    :cond_11
    invoke-virtual {v5}, Lde/luca/youtubeskip/SkipService$Yt;->release()V

    .line 436
    if-eqz v14, :cond_0

    .line 437
    move-object/from16 v0, p0

    iget-object v2, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v2}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v2

    .line 438
    move-object/from16 v0, p0

    iget-object v4, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v4, v3}, Lde/luca/youtubeskip/AdMuter;->update(Z)V

    .line 439
    if-nez v2, :cond_12

    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v3}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v3

    if-eqz v3, :cond_12

    .line 440
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    move-object/from16 v0, p0

    iget-object v4, v0, Lde/luca/youtubeskip/SkipService;->adPoll:Ljava/lang/Runnable;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 441
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    move-object/from16 v0, p0

    iget-object v4, v0, Lde/luca/youtubeskip/SkipService;->adPoll:Ljava/lang/Runnable;

    const-wide/16 v6, 0x2bc

    invoke-virtual {v3, v4, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 443
    :cond_12
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v3}, Lde/luca/youtubeskip/AdMuter;->isActive()Z

    move-result v3

    if-eq v2, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    goto/16 :goto_0

    .line 432
    :catchall_0
    move-exception v2

    move-object v3, v2

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v2}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_d

    .line 433
    :cond_13
    invoke-virtual {v5}, Lde/luca/youtubeskip/SkipService$Yt;->release()V

    .line 434
    throw v3

    :cond_14
    move v3, v2

    goto :goto_b

    :cond_15
    move v2, v10

    goto/16 :goto_9

    :cond_16
    move v2, v10

    goto/16 :goto_a

    :cond_17
    move v2, v4

    goto/16 :goto_6
.end method

.method private screenOn()Z
    .locals 1

    .prologue
    .line 248
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->power:Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->power:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private trySkip(Landroid/view/accessibility/AccessibilityNodeInfo;JLde/luca/youtubeskip/SkipService$Yt;)Z
    .locals 10

    .prologue
    const/16 v8, 0x10

    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 568
    iget-boolean v3, p4, Lde/luca/youtubeskip/SkipService$Yt;->pip:Z

    .line 569
    if-eqz v3, :cond_1

    .line 571
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 572
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 573
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    move v6, v7

    .line 652
    :cond_0
    :goto_0
    return v6

    .line 576
    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 578
    if-eqz v3, :cond_3

    move v0, v6

    :goto_1
    move v1, v7

    move-object v2, p1

    .line 579
    :goto_2
    if-ge v1, v0, :cond_4

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v5

    if-nez v5, :cond_4

    .line 580
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 581
    if-eqz v2, :cond_2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 579
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 578
    :cond_3
    const/4 v0, 0x4

    goto :goto_1

    .line 584
    :cond_4
    if-eqz v2, :cond_7

    if-nez v3, :cond_5

    :try_start_0
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_5
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 585
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    .line 586
    invoke-virtual {v2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Klick"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v3, :cond_6

    const-string v0, " (kleines Fenster)"

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, p3, v0, p1}, Lde/luca/youtubeskip/SkipService;->onSkipped(JLjava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 591
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_4

    .line 587
    :cond_6
    :try_start_1
    const-string v0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 591
    :cond_7
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v1, v0

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->recycle(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto :goto_6

    .line 592
    :cond_8
    throw v1

    .line 594
    :cond_9
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-eqz v0, :cond_b

    .line 596
    invoke-virtual {p1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 597
    invoke-virtual {p1, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 598
    const-string v0, "Fokus+Klick (Fernseher)"

    invoke-direct {p0, p2, p3, v0, p1}, Lde/luca/youtubeskip/SkipService;->onSkipped(JLjava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto/16 :goto_0

    .line 601
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u00dcberspringen-Button gefunden, Klick NICHT m\u00f6glich:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/luca/youtubeskip/SkipService;->describe(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    move v6, v7

    .line 602
    goto/16 :goto_0

    .line 605
    :cond_b
    if-eqz v3, :cond_c

    move v6, v7

    goto/16 :goto_0

    .line 606
    :cond_c
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 607
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 608
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0

    if-nez v0, :cond_e

    :cond_d
    move v6, v7

    goto/16 :goto_0

    .line 609
    :cond_e
    iget-object v0, p4, Lde/luca/youtubeskip/SkipService$Yt;->covers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 611
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_f

    move v6, v7

    goto/16 :goto_0

    .line 613
    :cond_10
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 614
    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 615
    new-instance v8, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v8}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v0, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x46

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 616
    invoke-virtual {v8, v0}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v0

    .line 617
    invoke-virtual {v0}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v1

    .line 618
    iput-boolean v6, p0, Lde/luca/youtubeskip/SkipService;->gesturePending:Z

    .line 619
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_13

    move v0, v6

    .line 620
    :goto_7
    if-eqz v0, :cond_11

    iget-object v2, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v2, v6}, Lde/luca/youtubeskip/BlackMode;->setPassThrough(Z)V

    .line 621
    :cond_11
    new-instance v2, Lde/luca/youtubeskip/SkipService$8;

    invoke-direct {v2, p0, v0}, Lde/luca/youtubeskip/SkipService$8;-><init>(Lde/luca/youtubeskip/SkipService;Z)V

    .line 637
    if-eqz v0, :cond_14

    .line 638
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    new-instance v3, Lde/luca/youtubeskip/SkipService$9;

    invoke-direct {v3, p0, v1, v2}, Lde/luca/youtubeskip/SkipService$9;-><init>(Lde/luca/youtubeskip/SkipService;Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;)V

    const-wide/16 v4, 0x50

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 651
    :cond_12
    const-string v0, "Tipp-Geste"

    invoke-direct {p0, p2, p3, v0, p1}, Lde/luca/youtubeskip/SkipService;->onSkipped(JLjava/lang/String;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    goto/16 :goto_0

    :cond_13
    move v0, v7

    .line 619
    goto :goto_7

    .line 647
    :cond_14
    const/4 v0, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lde/luca/youtubeskip/SkipService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 648
    iput-boolean v7, p0, Lde/luca/youtubeskip/SkipService;->gesturePending:Z

    move v6, v7

    .line 649
    goto/16 :goto_0
.end method

.method private versionName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 253
    :try_start_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 255
    :goto_0
    return-object v0

    .line 254
    :catch_0
    move-exception v0

    .line 255
    const-string v0, "?"

    goto :goto_0
.end method


# virtual methods
.method isBlack()Z
    .locals 1

    .prologue
    .line 218
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    .prologue
    .line 354
    if-nez p1, :cond_1

    .line 362
    :cond_0
    :goto_0
    return-void

    .line 355
    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/high16 v1, 0x400000

    if-ne v0, v1, :cond_2

    .line 356
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->ensureWatching()V

    goto :goto_0

    .line 359
    :cond_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->isYouTube(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 360
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->ensureWatching()V

    .line 361
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->requestScan()V

    goto :goto_0
.end method

.method public onInterrupt()V
    .locals 0

    .prologue
    .line 687
    return-void
.end method

.method protected onServiceConnected()V
    .locals 3

    .prologue
    .line 134
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 135
    sput-object p0, Lde/luca/youtubeskip/SkipService;->instance:Lde/luca/youtubeskip/SkipService;

    .line 136
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/SkipService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->power:Landroid/os/PowerManager;

    .line 137
    invoke-static {p0}, Lde/luca/youtubeskip/SkipService;->isTv(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    .line 138
    new-instance v0, Lde/luca/youtubeskip/BlackMode;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/BlackMode;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    .line 139
    new-instance v0, Lde/luca/youtubeskip/AdMuter;

    iget-object v1, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-direct {v0, p0, v1}, Lde/luca/youtubeskip/AdMuter;-><init>(Landroid/content/Context;Lde/luca/youtubeskip/BlackMode;)V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    .line 140
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    new-instance v1, Lde/luca/youtubeskip/SkipService$4;

    invoke-direct {v1, p0}, Lde/luca/youtubeskip/SkipService$4;-><init>(Lde/luca/youtubeskip/SkipService;)V

    iput-object v1, v0, Lde/luca/youtubeskip/BlackMode;->onUserDismiss:Ljava/lang/Runnable;

    .line 147
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    new-instance v1, Lde/luca/youtubeskip/SkipService$5;

    invoke-direct {v1, p0}, Lde/luca/youtubeskip/SkipService$5;-><init>(Lde/luca/youtubeskip/SkipService;)V

    iput-object v1, v0, Lde/luca/youtubeskip/BlackMode;->onFabClick:Ljava/lang/Runnable;

    .line 153
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v0

    .line 154
    if-eqz v0, :cond_0

    .line 155
    iget v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->eventTypes:I

    const v2, 0x400008

    or-int/2addr v1, v2

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->eventTypes:I

    .line 157
    sget-object v1, Lde/luca/youtubeskip/SkipService;->YT_PACKAGES:[Ljava/lang/String;

    iput-object v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->packageNames:[Ljava/lang/String;

    .line 158
    iget v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit16 v1, v1, 0x150

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 161
    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/SkipService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 163
    :cond_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->getAccessibilityButtonController()Landroid/accessibilityservice/AccessibilityButtonController;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_1

    .line 165
    new-instance v1, Lde/luca/youtubeskip/SkipService$6;

    invoke-direct {v1, p0}, Lde/luca/youtubeskip/SkipService$6;-><init>(Lde/luca/youtubeskip/SkipService;)V

    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityButtonController;->registerAccessibilityButtonCallback(Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;)V

    .line 173
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dienst gestartet (Version "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->versionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 175
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-eqz v0, :cond_2

    const-string v0, ", Fernseher"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 173
    invoke-static {p0, v0}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 177
    return-void

    .line 175
    :cond_2
    const-string v0, ""

    goto :goto_0
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 181
    sput-object v1, Lde/luca/youtubeskip/SkipService;->instance:Lde/luca/youtubeskip/SkipService;

    .line 182
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 183
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->stop()V

    .line 184
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->destroy()V

    .line 185
    :cond_1
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 186
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method toggleBlack()Z
    .locals 1

    .prologue
    .line 206
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 214
    :goto_0
    return v0

    .line 207
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 208
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 209
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->adMuter:Lde/luca/youtubeskip/AdMuter;

    invoke-virtual {v0}, Lde/luca/youtubeskip/AdMuter;->onBlackDismissed()V

    .line 213
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lde/luca/youtubeskip/SkipService;->updateTile()V

    .line 214
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    goto :goto_0

    .line 210
    :cond_2
    iget-boolean v0, p0, Lde/luca/youtubeskip/SkipService;->tv:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService;->isYouTubeOnTop()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->showBlack()V

    goto :goto_1
.end method

.method toggleBlackFromTile()V
    .locals 4

    .prologue
    .line 223
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 224
    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/SkipService;->performGlobalAction(I)Z

    .line 226
    :cond_0
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService;->handler:Landroid/os/Handler;

    new-instance v1, Lde/luca/youtubeskip/SkipService$7;

    invoke-direct {v1, p0}, Lde/luca/youtubeskip/SkipService$7;-><init>(Lde/luca/youtubeskip/SkipService;)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 232
    return-void
.end method

.method updateTile()V
    .locals 2

    .prologue
    .line 236
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lde/luca/youtubeskip/BlackTile;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Landroid/service/quicksettings/TileService;->requestListeningState(Landroid/content/Context;Landroid/content/ComponentName;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 239
    :goto_0
    return-void

    .line 237
    :catch_0
    move-exception v0

    goto :goto_0
.end method
