.class final Lde/luca/youtubeskip/Labels;
.super Ljava/lang/Object;
.source "Labels.java"


# static fields
.field private static final AD_BADGE:Ljava/util/regex/Pattern;

.field private static final AD_COUNTER:Ljava/util/regex/Pattern;

.field private static final AD_ID_PARTS:[Ljava/lang/String;

.field static final AD_QUERIES:[Ljava/lang/String;

.field private static final DIAG:Ljava/util/regex/Pattern;

.field private static final SKIP_LABEL:Ljava/util/regex/Pattern;

.field static final SKIP_QUERIES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 17
    const-string v0, "^(\u00fcberspringen|werbung \u00fcberspringen|anzeige \u00fcberspringen|anzeigen \u00fcberspringen|skip|skip ad|skip ads|salta|salta annuncio|salta annunci|salta pubblicit\u00e0)\\s*[\u25b6\u25b7\u25b8\u25ba\u276f\u203a\u00bb|\\p{P}\\d\\s]*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/luca/youtubeskip/Labels;->SKIP_LABEL:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "^(anzeige|anzeigen|werbung|ad|ads|sponsored|gesponsert|annuncio|annunci|sponsorizzato)\\s*[\u00b7\u2022\u2027]\\s*.*\\d{1,2}:\\d{2}.*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/luca/youtubeskip/Labels;->AD_BADGE:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "^(anzeige|werbung|ad|sponsored|annuncio)\\s+\\d+\\s+(von|of|di)\\s+\\d+.*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/luca/youtubeskip/Labels;->AD_COUNTER:Ljava/util/regex/Pattern;

    .line 36
    const/16 v1, 0xa

    new-array v0, v1, [Ljava/lang/String;

    const/16 v7, 0x0

    const-string v1, "_ad_progress_"

    aput-object v1, v0, v7

    const/16 v7, 0x1

    const-string v1, "_ad_countdown_"

    aput-object v1, v0, v7

    const/16 v7, 0x2

    const-string v1, "_skip_ad_"

    aput-object v1, v0, v7

    const/16 v7, 0x3

    const-string v1, "_player_ad_"

    aput-object v1, v0, v7

    const/16 v7, 0x4

    const-string v1, "_ad_badge_"

    aput-object v1, v0, v7

    const/16 v7, 0x5

    const-string v1, "_ad_attribution_"

    aput-object v1, v0, v7

    const/16 v7, 0x6

    const-string v1, "_ad_cta_"

    aput-object v1, v0, v7

    const/16 v7, 0x7

    const-string v1, "_visit_advertiser_"

    aput-object v1, v0, v7

    const/16 v7, 0x8

    const-string v1, "_ad_overlay_"

    aput-object v1, v0, v7

    const/16 v7, 0x9

    const-string v1, "_ad_info_"

    aput-object v1, v0, v7

    sput-object v0, Lde/luca/youtubeskip/Labels;->AD_ID_PARTS:[Ljava/lang/String;

    .line 44
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u00fcberspringen"

    aput-object v1, v0, v2

    const-string v1, "skip"

    aput-object v1, v0, v3

    const-string v1, "salta"

    aput-object v1, v0, v4

    sput-object v0, Lde/luca/youtubeskip/Labels;->SKIP_QUERIES:[Ljava/lang/String;

    .line 45
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "anzeige"

    aput-object v1, v0, v2

    const-string v1, "werbung"

    aput-object v1, v0, v3

    const-string v1, "sponsor"

    aput-object v1, v0, v4

    const-string v1, "annunci"

    aput-object v1, v0, v5

    const-string v1, "gesponsert"

    aput-object v1, v0, v6

    const/4 v1, 0x5

    const-string v2, "ad \u00b7"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ad \u2022"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "ads \u00b7"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "ad 1"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "ad 2"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "ad 3"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "ad 4"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "ad 5"

    aput-object v2, v0, v1

    sput-object v0, Lde/luca/youtubeskip/Labels;->AD_QUERIES:[Ljava/lang/String;

    .line 51
    const-string v0, "(\u00fcberspring|skip|salta|anzeige|werbung|sponsor|gesponsert|annunc|pubblicit|\\bad\\b|\\bads\\b|_ad|ad_|advert)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/luca/youtubeskip/Labels;->DIAG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    return-void
.end method

.method private static find(Ljava/lang/CharSequence;)Z
    .locals 3

    .prologue
    .line 91
    invoke-static {p0}, Lde/luca/youtubeskip/Labels;->norm(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x50

    if-gt v1, v2, :cond_0

    sget-object v1, Lde/luca/youtubeskip/Labels;->DIAG:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static isAdId(Ljava/lang/String;)Z
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 73
    if-nez p0, :cond_1

    .line 79
    :cond_0
    :goto_0
    return v0

    .line 74
    :cond_1
    const-string v1, ":id/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 75
    if-ltz v1, :cond_2

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_2
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 76
    sget-object v3, Lde/luca/youtubeskip/Labels;->AD_ID_PARTS:[Ljava/lang/String;

    array-length v4, v3

    move v1, v0

    :goto_1
    if-ge v1, v4, :cond_0

    aget-object v5, v3, v1

    .line 77
    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    .line 76
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method static isAdText(Ljava/lang/CharSequence;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 67
    invoke-static {p0}, Lde/luca/youtubeskip/Labels;->norm(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 68
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x3c

    if-le v2, v3, :cond_1

    .line 69
    :cond_0
    :goto_0
    return v0

    :cond_1
    sget-object v2, Lde/luca/youtubeskip/Labels;->AD_BADGE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lde/luca/youtubeskip/Labels;->AD_COUNTER:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method static isDiagRelevant(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 84
    invoke-static {p0}, Lde/luca/youtubeskip/Labels;->find(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lde/luca/youtubeskip/Labels;->find(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 87
    :goto_0
    return v0

    .line 85
    :cond_1
    if-nez p2, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    .line 86
    :cond_2
    const-string v0, ":id/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 87
    if-ltz v0, :cond_3

    add-int/lit8 v0, v0, 0x4

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_3
    invoke-static {p2}, Lde/luca/youtubeskip/Labels;->find(Ljava/lang/CharSequence;)Z

    move-result v0

    goto :goto_0
.end method

.method static isSkipLabel(Ljava/lang/CharSequence;)Z
    .locals 3

    .prologue
    .line 61
    invoke-static {p0}, Lde/luca/youtubeskip/Labels;->norm(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x28

    if-le v1, v2, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 63
    :goto_0
    return v0

    :cond_1
    sget-object v1, Lde/luca/youtubeskip/Labels;->SKIP_LABEL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    goto :goto_0
.end method

.method static norm(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 56
    if-nez p0, :cond_0

    const-string v0, ""

    .line 57
    :goto_0
    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa0

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
