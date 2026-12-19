.class Lde/luca/youtubeskip/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/luca/youtubeskip/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/luca/youtubeskip/MainActivity;

.field final synthetic val$root:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lde/luca/youtubeskip/MainActivity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 111
    iput-object p1, p0, Lde/luca/youtubeskip/MainActivity$1;->this$0:Lde/luca/youtubeskip/MainActivity;

    iput-object p2, p0, Lde/luca/youtubeskip/MainActivity$1;->val$root:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 7

    .prologue
    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v5, 0x41c00000    # 24.0f

    .line 115
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-ge v0, v1, :cond_0

    .line 120
    :goto_0
    return-object p2

    .line 117
    :cond_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 116
    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 118
    iget-object v1, p0, Lde/luca/youtubeskip/MainActivity$1;->val$root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lde/luca/youtubeskip/MainActivity$1;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v2, v5}, Lde/luca/youtubeskip/MainActivity;->access$000(Lde/luca/youtubeskip/MainActivity;F)I

    move-result v2

    iget v3, v0, Landroid/graphics/Insets;->left:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lde/luca/youtubeskip/MainActivity$1;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v3, v6}, Lde/luca/youtubeskip/MainActivity;->access$000(Lde/luca/youtubeskip/MainActivity;F)I

    move-result v3

    iget v4, v0, Landroid/graphics/Insets;->top:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lde/luca/youtubeskip/MainActivity$1;->this$0:Lde/luca/youtubeskip/MainActivity;

    .line 119
    invoke-static {v4, v5}, Lde/luca/youtubeskip/MainActivity;->access$000(Lde/luca/youtubeskip/MainActivity;F)I

    move-result v4

    iget v5, v0, Landroid/graphics/Insets;->right:I

    add-int/2addr v4, v5

    iget-object v5, p0, Lde/luca/youtubeskip/MainActivity$1;->this$0:Lde/luca/youtubeskip/MainActivity;

    invoke-static {v5, v6}, Lde/luca/youtubeskip/MainActivity;->access$000(Lde/luca/youtubeskip/MainActivity;F)I

    move-result v5

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v0, v5

    .line 118
    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_0
.end method
