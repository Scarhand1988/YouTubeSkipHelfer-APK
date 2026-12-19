.class public Lde/luca/youtubeskip/BlackTile;
.super Landroid/service/quicksettings/TileService;
.source "BlackTile.java"


# static fields
.field private static moon:Landroid/graphics/drawable/Icon;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method

.method private static moonIcon()Landroid/graphics/drawable/Icon;
    .locals 8

    .prologue
    .line 21
    sget-object v0, Lde/luca/youtubeskip/BlackTile;->moon:Landroid/graphics/drawable/Icon;

    if-eqz v0, :cond_0

    sget-object v0, Lde/luca/youtubeskip/BlackTile;->moon:Landroid/graphics/drawable/Icon;

    .line 31
    :goto_0
    return-object v0

    .line 22
    :cond_0
    const/16 v0, 0x60

    .line 23
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 24
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 25
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 26
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 27
    int-to-float v4, v0

    const v5, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, v5

    int-to-float v5, v0

    const v6, 0x3f0a3d71    # 0.54f

    mul-float/2addr v5, v6

    int-to-float v6, v0

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v6, v7

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 28
    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 29
    int-to-float v4, v0

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v5

    int-to-float v5, v0

    const v6, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v6

    int-to-float v0, v0

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v6

    invoke-virtual {v2, v4, v5, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 30
    invoke-static {v1}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v0

    sput-object v0, Lde/luca/youtubeskip/BlackTile;->moon:Landroid/graphics/drawable/Icon;

    .line 31
    sget-object v0, Lde/luca/youtubeskip/BlackTile;->moon:Landroid/graphics/drawable/Icon;

    goto :goto_0
.end method

.method private refresh()V
    .locals 4

    .prologue
    const/16 v3, 0x1d

    .line 47
    invoke-virtual {p0}, Lde/luca/youtubeskip/BlackTile;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v1

    .line 48
    if-nez v1, :cond_0

    .line 61
    :goto_0
    return-void

    .line 49
    :cond_0
    sget-object v0, Lde/luca/youtubeskip/SkipService;->instance:Lde/luca/youtubeskip/SkipService;

    .line 50
    invoke-static {}, Lde/luca/youtubeskip/BlackTile;->moonIcon()Landroid/graphics/drawable/Icon;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/service/quicksettings/Tile;->setIcon(Landroid/graphics/drawable/Icon;)V

    .line 51
    const-string v2, "Schwarz-Modus"

    invoke-virtual {v1, v2}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 52
    if-nez v0, :cond_2

    .line 53
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 54
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_1

    const-string v0, "Bedienungshilfe aus"

    invoke-virtual {v1, v0}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 60
    :cond_1
    :goto_1
    invoke-virtual {v1}, Landroid/service/quicksettings/Tile;->updateTile()V

    goto :goto_0

    .line 56
    :cond_2
    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService;->isBlack()Z

    move-result v2

    .line 57
    if-eqz v2, :cond_3

    const/4 v0, 0x2

    :goto_2
    invoke-virtual {v1, v0}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 58
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v3, :cond_1

    if-eqz v2, :cond_4

    const-string v0, "An"

    :goto_3
    invoke-virtual {v1, v0}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 57
    :cond_3
    const/4 v0, 0x1

    goto :goto_2

    .line 58
    :cond_4
    const-string v0, "Nur \u00fcber YouTube"

    goto :goto_3
.end method


# virtual methods
.method public onClick()V
    .locals 1

    .prologue
    .line 41
    sget-object v0, Lde/luca/youtubeskip/SkipService;->instance:Lde/luca/youtubeskip/SkipService;

    .line 42
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/luca/youtubeskip/SkipService;->toggleBlackFromTile()V

    .line 44
    :goto_0
    return-void

    .line 43
    :cond_0
    invoke-direct {p0}, Lde/luca/youtubeskip/BlackTile;->refresh()V

    goto :goto_0
.end method

.method public onStartListening()V
    .locals 0

    .prologue
    .line 36
    invoke-direct {p0}, Lde/luca/youtubeskip/BlackTile;->refresh()V

    .line 37
    return-void
.end method
