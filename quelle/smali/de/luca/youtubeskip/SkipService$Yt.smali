.class final Lde/luca/youtubeskip/SkipService$Yt;
.super Ljava/lang/Object;
.source "SkipService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/luca/youtubeskip/SkipService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Yt"
.end annotation


# instance fields
.field final covers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field pip:Z

.field root:Landroid/view/accessibility/AccessibilityNodeInfo;

.field top:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService$Yt;->covers:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lde/luca/youtubeskip/SkipService$1;)V
    .locals 0

    .prologue
    .line 280
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService$Yt;-><init>()V

    return-void
.end method


# virtual methods
.method release()V
    .locals 1

    .prologue
    .line 288
    iget-object v0, p0, Lde/luca/youtubeskip/SkipService$Yt;->root:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v0}, Lde/luca/youtubeskip/SkipService;->access$1000(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 289
    const/4 v0, 0x0

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService$Yt;->root:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 290
    return-void
.end method
