.class final Lde/luca/youtubeskip/SkipService$FullResult;
.super Ljava/lang/Object;
.source "SkipService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/luca/youtubeskip/SkipService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FullResult"
.end annotation


# instance fields
.field final diagLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field idAd:Z

.field skipFound:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .prologue
    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 463
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/luca/youtubeskip/SkipService$FullResult;->diagLines:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lde/luca/youtubeskip/SkipService$1;)V
    .locals 0

    .prologue
    .line 460
    invoke-direct {p0}, Lde/luca/youtubeskip/SkipService$FullResult;-><init>()V

    return-void
.end method
