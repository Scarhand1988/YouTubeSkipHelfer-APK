.class public Lde/luca/youtubeskip/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final BG:I

.field private static final CORAL:I

.field private static final GREEN:I

.field private static final MUTED:I

.field private static final WHITE:I


# instance fields
.field private counter:Landroid/widget/TextView;

.field private diagView:Landroid/widget/TextView;

.field private statusDot:Landroid/graphics/drawable/GradientDrawable;

.field private statusText:Landroid/widget/TextView;

.field private statusTitle:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/16 v3, 0xff

    .line 24
    const/16 v0, 0x11

    const/16 v1, 0xb

    const/16 v2, 0x22

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lde/luca/youtubeskip/MainActivity;->BG:I

    .line 25
    const/16 v0, 0xf7

    const/16 v1, 0xf6

    invoke-static {v0, v1, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    .line 26
    const/16 v0, 0xbb

    const/16 v1, 0xb8

    const/16 v2, 0xd0

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    .line 27
    const/16 v0, 0x45

    const/16 v1, 0x58

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lde/luca/youtubeskip/MainActivity;->CORAL:I

    .line 28
    const/16 v0, 0x34

    const/16 v1, 0xd3

    const/16 v2, 0x99

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lde/luca/youtubeskip/MainActivity;->GREEN:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/luca/youtubeskip/MainActivity;F)I
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lde/luca/youtubeskip/MainActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->versionName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lde/luca/youtubeskip/MainActivity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 23
    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->youTubeVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lde/luca/youtubeskip/MainActivity;)V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->refreshDiag()V

    return-void
.end method

.method static synthetic access$400(Lde/luca/youtubeskip/MainActivity;Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 23
    invoke-direct {p0, p1}, Lde/luca/youtubeskip/MainActivity;->open(Landroid/content/Intent;)V

    return-void
.end method

.method private block(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 58
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 59
    int-to-float v1, p1

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 60
    return-object v0
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/Button;
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 83
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 85
    invoke-virtual {v2, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 86
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 87
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 88
    sget v1, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 89
    if-eqz p2, :cond_0

    sget v1, Lde/luca/youtubeskip/MainActivity;->CORAL:I

    :goto_0
    const/16 v3, 0x10

    .line 90
    if-eqz p2, :cond_1

    .line 89
    :goto_1
    invoke-direct {p0, v1, v3, v0}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 91
    const/high16 v0, 0x42500000    # 52.0f

    invoke-direct {p0, v0}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setMinHeight(I)V

    .line 92
    return-object v2

    .line 89
    :cond_0
    const/16 v1, 0x2b

    const/16 v3, 0x23

    const/16 v4, 0x41

    invoke-static {v1, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    goto :goto_0

    .line 90
    :cond_1
    const/16 v0, 0x54

    const/16 v4, 0x46

    const/16 v5, 0x70

    invoke-static {v0, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    goto :goto_1
.end method

.method private dp(F)I
    .locals 2

    .prologue
    .line 37
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getResources()Landroid/content/res/Resources;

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

.method private isServiceEnabled()Z
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 417
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 419
    if-nez v1, :cond_1

    .line 427
    :cond_0
    :goto_0
    return v0

    .line 420
    :cond_1
    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lde/luca/youtubeskip/SkipService;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 421
    new-instance v3, Landroid/text/TextUtils$SimpleStringSplitter;

    const/16 v4, 0x3a

    invoke-direct {v3, v4}, Landroid/text/TextUtils$SimpleStringSplitter;-><init>(C)V

    .line 422
    invoke-virtual {v3, v1}, Landroid/text/TextUtils$SimpleStringSplitter;->setString(Ljava/lang/String;)V

    .line 423
    :cond_2
    invoke-virtual {v3}, Landroid/text/TextUtils$SimpleStringSplitter;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 424
    invoke-virtual {v3}, Landroid/text/TextUtils$SimpleStringSplitter;->next()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    .line 425
    invoke-virtual {v2, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0
.end method

.method private open(Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 440
    :try_start_0
    invoke-virtual {p0, p1}, Lde/luca/youtubeskip/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 444
    :goto_0
    return-void

    .line 441
    :catch_0
    move-exception v0

    .line 442
    const-string v0, "Konnte die Einstellungen nicht \u00f6ffnen"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private prefSwitch(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Switch;
    .locals 3

    .prologue
    .line 363
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 365
    sget v1, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    .line 366
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextSize(F)V

    .line 367
    const-string v1, "stats"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, p2, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 368
    new-instance v1, Lde/luca/youtubeskip/MainActivity$9;

    invoke-direct {v1, p0, p2}, Lde/luca/youtubeskip/MainActivity$9;-><init>(Lde/luca/youtubeskip/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 375
    return-object v0
.end method

.method private refreshDiag()V
    .locals 6

    .prologue
    .line 379
    iget-object v0, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 388
    :goto_0
    return-void

    .line 380
    :cond_0
    invoke-static {p0}, Lde/luca/youtubeskip/DiagLog;->read(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 381
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 382
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 383
    invoke-static {p0}, Lde/luca/youtubeskip/SkipService;->isTv(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x2d

    .line 384
    :goto_1
    const/4 v4, 0x0

    array-length v5, v2

    sub-int v0, v5, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_2
    array-length v4, v2

    if-ge v0, v4, :cond_2

    .line 385
    aget-object v4, v2, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 384
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 383
    :cond_1
    const/16 v0, 0x14

    goto :goto_1

    .line 387
    :cond_2
    iget-object v2, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "(leer)"

    :goto_3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Letzte Eintr\u00e4ge:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3
.end method

.method private rounded(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .prologue
    .line 41
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 42
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 43
    int-to-float v1, p2

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 44
    if-eqz p3, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 45
    :cond_0
    return-object v0
.end method

.method private step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .prologue
    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 64
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    const/high16 v1, 0x41700000    # 15.0f

    sget v2, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-direct {p0, p2, v1, v2, v6}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 67
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 68
    sget v2, Lde/luca/youtubeskip/MainActivity;->CORAL:I

    const/16 v3, 0xe

    invoke-direct {p0, v2, v3, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 69
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 72
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 73
    invoke-direct {p0, v8}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 74
    const/high16 v3, 0x41800000    # 16.0f

    sget v4, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-direct {p0, p3, v3, v4, v6}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    sget v3, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, p4, v8, v3, v5}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 76
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 77
    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    return-void
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 3

    .prologue
    .line 49
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 52
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    if-eqz p4, :cond_0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 54
    :cond_0
    return-object v0
.end method

.method private versionName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 432
    :try_start_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    :goto_0
    return-object v0

    .line 433
    :catch_0
    move-exception v0

    .line 434
    const-string v0, "?"

    goto :goto_0
.end method

.method private youTubeVersion()Ljava/lang/String;
    .locals 3

    .prologue
    .line 392
    :try_start_0
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.google.android.youtube"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 394
    :goto_0
    return-object v0

    .line 393
    :catch_0
    move-exception v0

    .line 394
    const-string v0, "nicht gefunden"

    goto :goto_0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 13

    .prologue
    const/high16 v12, 0x41500000    # 13.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v10, 0x41a00000    # 20.0f

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 98
    const v0, 0x103022e

    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/MainActivity;->setTheme(I)V

    .line 99
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 100
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lde/luca/youtubeskip/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 101
    invoke-virtual {p0}, Lde/luca/youtubeskip/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lde/luca/youtubeskip/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 103
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 105
    sget v1, Lde/luca/youtubeskip/MainActivity;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 106
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 108
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 111
    new-instance v2, Lde/luca/youtubeskip/MainActivity$1;

    invoke-direct {v2, p0, v1}, Lde/luca/youtubeskip/MainActivity$1;-><init>(Lde/luca/youtubeskip/MainActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 123
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {p0, v5}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 125
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 126
    const/high16 v3, 0x7f010000

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 127
    const-string v3, "YouTube Skip Helfer Icon"

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 128
    const/16 v3, 0x16

    invoke-direct {p0, v8, v3, v8}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 129
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 130
    invoke-virtual {v2, v9}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 131
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42a40000    # 82.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x42a40000    # 82.0f

    invoke-direct {p0, v5}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    const-string v2, "YouTube Skip Helfer"

    const/high16 v3, 0x41e00000    # 28.0f

    sget v4, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-direct {p0, v2, v3, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    const-string v2, "Sichtbare \u00dcberspringen-Buttons automatisch antippen."

    const/high16 v3, 0x41800000    # 16.0f

    sget v4, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v2, v3, v4, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 135
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 136
    const/4 v3, 0x7

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 140
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 141
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 142
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x3b

    const/16 v6, 0x2f

    const/16 v7, 0x52

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 143
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 145
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 146
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 147
    sget v5, Lde/luca/youtubeskip/MainActivity;->CORAL:I

    const/4 v6, 0x6

    invoke-direct {p0, v5, v6, v8}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    iput-object v5, p0, Lde/luca/youtubeskip/MainActivity;->statusDot:Landroid/graphics/drawable/GradientDrawable;

    .line 148
    iget-object v5, p0, Lde/luca/youtubeskip/MainActivity;->statusDot:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 149
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    const-string v4, ""

    const/high16 v5, 0x41880000    # 17.0f

    sget v6, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-direct {p0, v4, v5, v6, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lde/luca/youtubeskip/MainActivity;->statusTitle:Landroid/widget/TextView;

    .line 151
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 152
    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 153
    iget-object v5, p0, Lde/luca/youtubeskip/MainActivity;->statusTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lde/luca/youtubeskip/MainActivity;->statusText:Landroid/widget/TextView;

    .line 156
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->statusText:Landroid/widget/TextView;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 157
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->statusText:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    const-string v3, ""

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lde/luca/youtubeskip/MainActivity;->counter:Landroid/widget/TextView;

    .line 159
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->counter:Landroid/widget/TextView;

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    invoke-static {p0}, Lde/luca/youtubeskip/SkipService;->isTv(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 164
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 166
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 167
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0xff

    const/16 v6, 0x7e

    const/16 v7, 0x8b

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 168
    const-string v3, "\ud83d\udcfa  FIRE TV \u2013 TESTVERSION"

    const/16 v4, 0xff

    const/16 v5, 0x7e

    const/16 v6, 0x8b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v3, v12, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    const-string v3, "1. Diagnose unten einschalten.\n2. Bedienungshilfe einschalten: zuerst unter Einstellungen \u2192 Bedienungshilfen versuchen. Fehlt sie dort, einmalig per ADB:\nadb shell settings put secure enabled_accessibility_services de.luca.youtubeskip/de.luca.youtubeskip.SkipService\nadb shell settings put secure accessibility_enabled 1\n3. YouTube \u00f6ffnen, Videos mit Werbung ansehen.\n4. Zur\u00fcck in diese App: Das Protokoll unten mit dem Handy abfotografieren und an Claude schicken.\n\nSchwarz-Modus und Mond-Knopf gibt es auf dem Fernseher nicht."

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 180
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 181
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 182
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 190
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x3b

    const/16 v6, 0x2f

    const/16 v7, 0x52

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 191
    const-string v3, "\ud83d\udd07  WERBUNG STUMM"

    const/16 v4, 0xff

    const/16 v5, 0x7e

    const/16 v6, 0x8b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v3, v12, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    const-string v3, "Erkennt die App eine laufende Werbung, schaltet sie den Ton aus und legt Schwarz dar\u00fcber. Danach kommt alles automatisch zur\u00fcck. Die Werbung l\u00e4uft trotzdem ab \u2013 sie wird nicht blockiert. \u00dcberspringbare Werbung wird weiterhin \u00fcbersprungen."

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 196
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 197
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    const-string v3, "Werbung stummschalten"

    const-string v4, "mute_ads"

    invoke-direct {p0, v3, v4}, Lde/luca/youtubeskip/MainActivity;->prefSwitch(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Switch;

    move-result-object v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    const-string v3, "Dabei Bildschirm schwarz"

    const-string v4, "mute_ads_black"

    invoke-direct {p0, v3, v4}, Lde/luca/youtubeskip/MainActivity;->prefSwitch(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/Switch;

    move-result-object v3

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 206
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x3b

    const/16 v6, 0x2f

    const/16 v7, 0x52

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 207
    const-string v3, "\u263e  SCHWARZ-MODUS"

    const/16 v4, 0xff

    const/16 v5, 0x7e

    const/16 v6, 0x8b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v3, v12, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    const-string v3, "Video in YouTube starten, dann auf den Mond-Knopf am rechten Rand tippen. Der Bildschirm wird schwarz, YouTube spielt weiter und Werbung wird weiter \u00fcbersprungen. Doppeltippen beendet den Modus. Den Knopf kannst du hoch- und runterschieben.\n\nHinweis: Das Display ist dabei an, nur schwarz. Mit der Ein/Aus-Taste pausiert YouTube wie gewohnt."

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 213
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 214
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 216
    const-string v4, "Mond-Knopf \u00fcber YouTube anzeigen"

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 217
    sget v4, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextColor(I)V

    .line 218
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextSize(F)V

    .line 219
    const-string v4, "stats"

    invoke-virtual {p0, v4, v8}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "fab_enabled"

    .line 220
    invoke-interface {v4, v5, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 219
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 221
    new-instance v4, Lde/luca/youtubeskip/MainActivity$2;

    invoke-direct {v4, p0}, Lde/luca/youtubeskip/MainActivity$2;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 228
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    const-string v3, "Alternativ: Kachel \u201eSchwarz-Modus\u201c in die Schnelleinstellungen ziehen (Leiste herunterwischen \u2192 Stift-Symbol), oder in den Bedienungshilfen bei \u201eYouTube Skip Helfer\u201c die Verkn\u00fcpfung einschalten."

    sget v4, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v12, v4, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 232
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 233
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 240
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x3b

    const/16 v6, 0x2f

    const/16 v7, 0x52

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    const-string v3, "\ud83d\udd0d  DIAGNOSE"

    const/16 v4, 0xff

    const/16 v5, 0x7e

    const/16 v6, 0x8b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v3, v12, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    const-string v3, "Zeichnet auf, welche werberelevanten Beschriftungen YouTube zeigt und was die App getan hat. Bleibt nur auf dem Handy (max. 400 Zeilen), keine Videotitel. Zum Verbessern der Erkennung: einschalten, Videos mit Werbung ansehen, dann \u201eProtokoll kopieren\u201c und an Claude schicken. Danach wieder ausschalten, das spart Akku."

    const/high16 v4, 0x41600000    # 14.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 247
    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 248
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 250
    const-string v4, "Diagnose aufzeichnen"

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 251
    sget v4, Lde/luca/youtubeskip/MainActivity;->WHITE:I

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextColor(I)V

    .line 252
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextSize(F)V

    .line 253
    const-string v4, "stats"

    invoke-virtual {p0, v4, v8}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "diag_enabled"

    .line 254
    invoke-interface {v4, v5, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 253
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 255
    new-instance v4, Lde/luca/youtubeskip/MainActivity$3;

    invoke-direct {v4, p0}, Lde/luca/youtubeskip/MainActivity$3;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 266
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 267
    const-string v3, "Protokoll kopieren"

    invoke-direct {p0, v3, v8}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    .line 268
    new-instance v4, Lde/luca/youtubeskip/MainActivity$4;

    invoke-direct {v4, p0}, Lde/luca/youtubeskip/MainActivity$4;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    const-string v3, "Protokoll l\u00f6schen"

    invoke-direct {p0, v3, v8}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v3

    .line 284
    new-instance v4, Lde/luca/youtubeskip/MainActivity$5;

    invoke-direct {v4, p0}, Lde/luca/youtubeskip/MainActivity$5;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 291
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 292
    const-string v3, ""

    const/high16 v4, 0x41300000    # 11.0f

    sget v5, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v3, v4, v5, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    .line 293
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 294
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 295
    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity;->diagView:Landroid/widget/TextView;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 301
    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41980000    # 19.0f

    invoke-direct {p0, v4}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v10}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-direct {p0, v6}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 302
    const/16 v3, 0x22

    const/16 v4, 0x1a

    const/16 v5, 0x36

    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0x3b

    const/16 v6, 0x2f

    const/16 v7, 0x52

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-direct {p0, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->rounded(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 303
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    const-string v3, "IN 3 SCHRITTEN STARTEN"

    const/16 v4, 0xff

    const/16 v5, 0x7e

    const/16 v6, 0x8b

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v3, v12, v4, v9}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 305
    const-string v3, "1"

    const-string v4, "App freigeben"

    const-string v5, "App-Info \u00f6ffnen \u2192 oben rechts \u22ee \u2192 Eingeschr\u00e4nkte Einstellungen zulassen. Erscheint der Punkt nicht, ist das nicht n\u00f6tig."

    invoke-direct {p0, v2, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string v3, "2"

    const-string v4, "Bedienungshilfe aktivieren"

    const-string v5, "YouTube Skip Helfer in den Android-Bedienungshilfen einschalten."

    invoke-direct {p0, v2, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    const-string v3, "3"

    const-string v4, "YouTube \u00f6ffnen"

    const-string v5, "Eine \u00fcberspringbare Anzeige abwarten. Andere Werbung bleibt bestehen."

    invoke-direct {p0, v2, v3, v4, v5}, Lde/luca/youtubeskip/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    const-string v2, "1  App-Info \u00f6ffnen"

    invoke-direct {p0, v2, v8}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    .line 314
    new-instance v3, Lde/luca/youtubeskip/MainActivity$6;

    invoke-direct {v3, p0}, Lde/luca/youtubeskip/MainActivity$6;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    const-string v2, "2  Bedienungshilfe \u00f6ffnen"

    invoke-direct {p0, v2, v9}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    .line 323
    new-instance v3, Lde/luca/youtubeskip/MainActivity$7;

    invoke-direct {v3, p0}, Lde/luca/youtubeskip/MainActivity$7;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 329
    const/16 v3, 0xb

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    const-string v2, "3  YouTube starten"

    invoke-direct {p0, v2, v8}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    .line 331
    new-instance v3, Lde/luca/youtubeskip/MainActivity$8;

    invoke-direct {v3, p0}, Lde/luca/youtubeskip/MainActivity$8;-><init>(Lde/luca/youtubeskip/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    const/16 v3, 0xb

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    const-string v2, "Die Bedienungshilfe kann Bildschirminhalte lesen und Eingaben ausf\u00fchren. Diese App liest nur YouTube, geht nur f\u00fcr die Update-Suche ins Internet (GitHub) und speichert nur die Z\u00e4hler und Einstellungen auf dem Ger\u00e4t. Du kannst sie jederzeit in Android deaktivieren."

    sget v3, Lde/luca/youtubeskip/MainActivity;->MUTED:I

    invoke-direct {p0, v2, v12, v3, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 354
    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 355
    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Version "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->versionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    const/16 v4, 0x78

    const/16 v5, 0x72

    const/16 v6, 0x96

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v2, v3, v4, v8}, Lde/luca/youtubeskip/MainActivity;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 357
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Nach Updates suchen"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lde/luca/youtubeskip/MainActivity;->button(Ljava/lang/String;Z)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lde/luca/youtubeskip/UpdateTask;

    invoke-direct {v3, p0}, Lde/luca/youtubeskip/UpdateTask;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lde/luca/youtubeskip/MainActivity;->block(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    invoke-virtual {p0, v0}, Lde/luca/youtubeskip/MainActivity;->setContentView(Landroid/view/View;)V

    invoke-static {p0}, Lde/luca/youtubeskip/UpdateTask;->autoCheck(Landroid/app/Activity;)V

    .line 360
    return-void
.end method

.method protected onResume()V
    .locals 7

    .prologue
    const-wide/16 v4, 0x0

    const/4 v3, 0x0

    .line 400
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 401
    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->refreshDiag()V

    .line 402
    invoke-direct {p0}, Lde/luca/youtubeskip/MainActivity;->isServiceEnabled()Z

    move-result v1

    .line 403
    iget-object v2, p0, Lde/luca/youtubeskip/MainActivity;->statusDot:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    sget v0, Lde/luca/youtubeskip/MainActivity;->GREEN:I

    :goto_0
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 404
    iget-object v2, p0, Lde/luca/youtubeskip/MainActivity;->statusTitle:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const-string v0, "Bedienungshilfe aktiv"

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v2, p0, Lde/luca/youtubeskip/MainActivity;->statusText:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    .line 406
    const-string v0, "Alles bereit. Der Helfer l\u00e4uft automatisch im Hintergrund mit \u2013 auch nach einem Neustart. Diese App musst du daf\u00fcr nicht \u00f6ffnen."

    .line 405
    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    const-string v0, "stats"

    invoke-virtual {p0, v0, v3}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "skips"

    .line 410
    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 411
    const-string v2, "stats"

    invoke-virtual {p0, v2, v3}, Lde/luca/youtubeskip/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "mute_count"

    .line 412
    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 413
    iget-object v4, p0, Lde/luca/youtubeskip/MainActivity;->counter:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bisher \u00fcbersprungen: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u00b7   stummgeschaltet: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 414
    return-void

    .line 403
    :cond_0
    sget v0, Lde/luca/youtubeskip/MainActivity;->CORAL:I

    goto :goto_0

    .line 404
    :cond_1
    const-string v0, "Bedienungshilfe aus"

    goto :goto_1

    .line 408
    :cond_2
    const-string v0, "Noch nicht eingeschaltet. Folge den Schritten unten."

    goto :goto_2
.end method
