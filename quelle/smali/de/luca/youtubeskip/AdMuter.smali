.class final Lde/luca/youtubeskip/AdMuter;
.super Ljava/lang/Object;
.source "AdMuter.java"


# static fields
.field private static final END_GRACE_MS:J = 0x4b0L

.field static final KEY_MUTE:Ljava/lang/String; = "mute_ads"

.field static final KEY_MUTED_BY_US:Ljava/lang/String; = "muted_by_us"

.field static final KEY_MUTE_BLACK:Ljava/lang/String; = "mute_ads_black"

.field static final KEY_MUTE_COUNT:Ljava/lang/String; = "mute_count"

.field private static final MAX_AD_MS:J = 0x249f0L


# instance fields
.field private active:Z

.field private adSince:J

.field private final audio:Landroid/media/AudioManager;

.field private blackAllowed:Z

.field private blackByUs:Z

.field private final blackMode:Lde/luca/youtubeskip/BlackMode;

.field private final ctx:Landroid/content/Context;

.field private expired:Z

.field private lastSeen:J


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/luca/youtubeskip/BlackMode;)V
    .locals 3

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackAllowed:Z

    .line 42
    iput-object p1, p0, Lde/luca/youtubeskip/AdMuter;->ctx:Landroid/content/Context;

    .line 43
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lde/luca/youtubeskip/AdMuter;->audio:Landroid/media/AudioManager;

    .line 44
    iput-object p2, p0, Lde/luca/youtubeskip/AdMuter;->blackMode:Lde/luca/youtubeskip/BlackMode;

    .line 46
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "muted_by_us"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->unmute()V

    .line 47
    :cond_0
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .locals 3

    .prologue
    .line 50
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->ctx:Landroid/content/Context;

    const-string v1, "stats"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private start(J)V
    .locals 7

    .prologue
    const/4 v3, 0x3

    const/4 v6, 0x1

    .line 82
    iput-boolean v6, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    .line 83
    iget-object v1, p0, Lde/luca/youtubeskip/AdMuter;->ctx:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WERBUNG erkannt \u2192 stumm"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackAllowed:Z

    if-eqz v0, :cond_2

    const-string v0, ""

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    iput-wide p1, p0, Lde/luca/youtubeskip/AdMuter;->adSince:J

    .line 85
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 87
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->audio:Landroid/media/AudioManager;

    const/4 v1, 0x3

    const/16 v2, -0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 88
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "muted_by_us"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mute_count"

    .line 89
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "mute_count"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    :cond_0
    :goto_1
    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackAllowed:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mute_ads_black"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    if-nez v0, :cond_1

    .line 95
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->blackMode:Lde/luca/youtubeskip/BlackMode;

    const-string v1, "Werbung l\u00e4uft \u00b7 Ton aus"

    invoke-virtual {v0, v1}, Lde/luca/youtubeskip/BlackMode;->showBlack(Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->isBlack()Z

    move-result v0

    iput-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackByUs:Z

    .line 98
    :cond_1
    return-void

    .line 83
    :cond_2
    const-string v0, " (kleines Fenster/andere App vorne)"

    goto :goto_0

    .line 90
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private unmute()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 117
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "muted_by_us"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    :goto_0
    return-void

    .line 119
    :cond_0
    :try_start_0
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->audio:Landroid/media/AudioManager;

    const/4 v1, 0x3

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    :goto_1
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "muted_by_us"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 120
    :catch_0
    move-exception v0

    goto :goto_1
.end method


# virtual methods
.method enabled()Z
    .locals 3

    .prologue
    .line 54
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mute_ads"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method isActive()Z
    .locals 1

    .prologue
    .line 58
    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    return v0
.end method

.method onBlackDismissed()V
    .locals 1

    .prologue
    .line 113
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackByUs:Z

    .line 114
    return-void
.end method

.method setBlackAllowed(Z)V
    .locals 0

    .prologue
    .line 38
    iput-boolean p1, p0, Lde/luca/youtubeskip/AdMuter;->blackAllowed:Z

    .line 39
    return-void
.end method

.method stop()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 102
    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->ctx:Landroid/content/Context;

    const-string v1, "WERBUNG vorbei \u2192 Ton/Bild zur\u00fcck"

    invoke-static {v0, v1}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    :cond_0
    iput-boolean v2, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    .line 104
    invoke-direct {p0}, Lde/luca/youtubeskip/AdMuter;->unmute()V

    .line 105
    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->blackByUs:Z

    if-eqz v0, :cond_1

    .line 106
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->blackMode:Lde/luca/youtubeskip/BlackMode;

    invoke-virtual {v0}, Lde/luca/youtubeskip/BlackMode;->hideBlack()V

    .line 107
    iput-boolean v2, p0, Lde/luca/youtubeskip/AdMuter;->blackByUs:Z

    .line 109
    :cond_1
    return-void
.end method

.method update(Z)V
    .locals 4

    .prologue
    .line 65
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 66
    if-eqz p1, :cond_3

    .line 67
    iput-wide v0, p0, Lde/luca/youtubeskip/AdMuter;->lastSeen:J

    .line 68
    invoke-virtual {p0}, Lde/luca/youtubeskip/AdMuter;->enabled()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lde/luca/youtubeskip/AdMuter;->expired:Z

    if-eqz v2, :cond_1

    .line 79
    :cond_0
    :goto_0
    return-void

    .line 69
    :cond_1
    iget-boolean v2, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    if-nez v2, :cond_2

    invoke-direct {p0, v0, v1}, Lde/luca/youtubeskip/AdMuter;->start(J)V

    goto :goto_0

    .line 70
    :cond_2
    iget-wide v2, p0, Lde/luca/youtubeskip/AdMuter;->adSince:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x249f0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 71
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->expired:Z

    .line 72
    iget-object v0, p0, Lde/luca/youtubeskip/AdMuter;->ctx:Landroid/content/Context;

    const-string v1, "Sicherheitsgrenze 150 s erreicht \u2192 freigegeben"

    invoke-static {v0, v1}, Lde/luca/youtubeskip/DiagLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Lde/luca/youtubeskip/AdMuter;->stop()V

    goto :goto_0

    .line 75
    :cond_3
    iget-wide v2, p0, Lde/luca/youtubeskip/AdMuter;->lastSeen:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4b0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 76
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->expired:Z

    .line 77
    iget-boolean v0, p0, Lde/luca/youtubeskip/AdMuter;->active:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/luca/youtubeskip/AdMuter;->stop()V

    goto :goto_0
.end method
