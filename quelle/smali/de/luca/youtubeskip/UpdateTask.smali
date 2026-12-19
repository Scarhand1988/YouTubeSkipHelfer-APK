.class final Lde/luca/youtubeskip/UpdateTask;
.super Ljava/lang/Object;
.source "UpdateTask.java"

# Update-Funktion: liest latest.json im öffentlichen APK-Repo, bietet neue Versionen an,
# lädt die APK in eine Installations-Sitzung; Android fragt vor dem Installieren selbst nach.

.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;


.field static final JSON:Ljava/lang/String; = "https://raw.githubusercontent.com/Scarhand1988/YouTubeSkipHelfer-APK/main/latest.json"

.field final a:Landroid/app/Activity;

.field manual:Z

.field phase:I

.field code:I

.field name:Ljava/lang/String;

.field url:Ljava/lang/String;

.field err:Ljava/lang/String;


.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    return-void
.end method


# Beim App-Start: höchstens alle 6 Stunden still nachsehen
.method static autoCheck(Landroid/app/Activity;)V
    .locals 8

    const-string v0, "update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v1, "lastCheck"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0x1499700

    cmp-long v4, v4, v6

    if-gez v4, :go

    return-void

    :go
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Lde/luca/youtubeskip/UpdateTask;

    invoke-direct {v0, p0}, Lde/luca/youtubeskip/UpdateTask;-><init>(Landroid/app/Activity;)V

    invoke-direct {v0}, Lde/luca/youtubeskip/UpdateTask;->start()V

    return-void
.end method


.method private start()V
    .locals 2

    iget-boolean v0, p0, Lde/luca/youtubeskip/UpdateTask;->manual:Z

    if-eqz v0, :s

    const-string v0, "Suche nach Updates \u2026"

    invoke-direct {p0, v0}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    :s
    const/4 v0, 0x0

    iput v0, p0, Lde/luca/youtubeskip/UpdateTask;->phase:I

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


.method private toast(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# Knopf "Nach Updates suchen"
.method public onClick(Landroid/view/View;)V
    .locals 2

    new-instance v0, Lde/luca/youtubeskip/UpdateTask;

    iget-object v1, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lde/luca/youtubeskip/UpdateTask;-><init>(Landroid/app/Activity;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lde/luca/youtubeskip/UpdateTask;->manual:Z

    invoke-direct {v0}, Lde/luca/youtubeskip/UpdateTask;->start()V

    return-void
.end method


# Dialog "Jetzt installieren"
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    const/4 v0, -0x1

    if-eq p2, v0, :yes

    return-void

    :yes
    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :ok

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v1

    if-nez v1, :ok

    const-string v1, "Einmalig n\u00f6tig: \u201eAus dieser Quelle zulassen\u201c einschalten. Danach zur\u00fcck und erneut \u201eNach Updates suchen\u201c antippen."

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "package:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    return-void

    :ok
    const-string v1, "Update wird geladen \u2026"

    invoke-direct {p0, v1}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    const/4 v1, 0x2

    iput v1, p0, Lde/luca/youtubeskip/UpdateTask;->phase:I

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method


# Phasen: 0 = Version abfragen (Hintergrund), 1 = Ergebnis zeigen (UI),
#         2 = herunterladen und installieren (Hintergrund), 3 = Fehler zeigen (UI)
.method public run()V
    .locals 6

    iget v0, p0, Lde/luca/youtubeskip/UpdateTask;->phase:I

    if-nez v0, :p1

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://raw.githubusercontent.com/Scarhand1988/YouTubeSkipHelfer-APK/main/latest.json?t="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/luca/youtubeskip/UpdateTask;->fetch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "versionCode"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lde/luca/youtubeskip/UpdateTask;->code:I

    const-string v0, "versionName"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->name:Ljava/lang/String;

    const-string v0, "apk"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->url:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :post1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->err:Ljava/lang/String;

    :post1
    const/4 v0, 0x1

    iput v0, p0, Lde/luca/youtubeskip/UpdateTask;->phase:I

    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :p1
    const/4 v1, 0x1

    if-ne v0, v1, :p2

    invoke-direct {p0}, Lde/luca/youtubeskip/UpdateTask;->showResult()V

    return-void

    :p2
    const/4 v1, 0x2

    if-ne v0, v1, :p3

    :try_start_1
    invoke-direct {p0}, Lde/luca/youtubeskip/UpdateTask;->install()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->err:Ljava/lang/String;

    const/4 v0, 0x3

    iput v0, p0, Lde/luca/youtubeskip/UpdateTask;->phase:I

    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :p3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Update fehlgeschlagen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lde/luca/youtubeskip/UpdateTask;->err:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    return-void
.end method


.method private showResult()V
    .locals 5

    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :c

    return-void

    :c
    iget-object v1, p0, Lde/luca/youtubeskip/UpdateTask;->err:Ljava/lang/String;

    if-eqz v1, :ok

    iget-boolean v2, p0, Lde/luca/youtubeskip/UpdateTask;->manual:Z

    if-eqz v2, :r

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Keine Verbindung zu GitHub. Bitte sp\u00e4ter erneut versuchen. ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    :r
    return-void

    :ok
    invoke-static {v0}, Lde/luca/youtubeskip/UpdateTask;->installed(Landroid/content/Context;)I

    move-result v1

    iget v2, p0, Lde/luca/youtubeskip/UpdateTask;->code:I

    if-le v2, v1, :latest

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Update verf\u00fcgbar"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "YouTube Skip Helfer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lde/luca/youtubeskip/UpdateTask;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ist da. Deine Einstellungen bleiben erhalten."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Jetzt installieren"

    invoke-virtual {v1, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Sp\u00e4ter"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :latest
    iget-boolean v2, p0, Lde/luca/youtubeskip/UpdateTask;->manual:Z

    if-eqz v2, :e

    const-string v2, "Du hast schon die neueste Version."

    invoke-direct {p0, v2}, Lde/luca/youtubeskip/UpdateTask;->toast(Ljava/lang/String;)V

    :e
    return-void
.end method


.method static installed(Landroid/content/Context;)I
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method


.method static open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 3

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v1, "User-Agent"

    const-string v2, "YouTubeSkipHelfer-Android"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :ok

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string p0, "HTTP "

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :ok
    return-object v0
.end method


.method static fetch(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    invoke-static {p0}, Lde/luca/youtubeskip/UpdateTask;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x2000

    new-array v3, v3, [B

    :loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :done

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :loop

    :done
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const-string v1, "UTF-8"

    invoke-virtual {v2, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# Lädt die APK direkt in eine Installations-Sitzung
.method private install()V
    .locals 14

    iget-object v0, p0, Lde/luca/youtubeskip/UpdateTask;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v1

    new-instance v2, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v2

    :try_start_0
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v3

    iget-object v4, p0, Lde/luca/youtubeskip/UpdateTask;->url:Ljava/lang/String;

    invoke-static {v4}, Lde/luca/youtubeskip/UpdateTask;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    move-object v6, v3

    const-string v7, "update.apk"

    const-wide/16 v8, 0x0

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v10

    invoke-virtual/range {v6 .. v11}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v12

    const/high16 v13, 0x10000

    new-array v13, v13, [B

    :loop
    invoke-virtual {v5, v13}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :done

    const/4 v7, 0x0

    invoke-virtual {v12, v13, v7, v6}, Ljava/io/OutputStream;->write([BII)V

    goto :loop

    :done
    invoke-virtual {v3, v12}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    new-instance v4, Landroid/content/Intent;

    const-class v5, Lde/luca/youtubeskip/UpdateReceiver;

    invoke-direct {v4, v0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "de.luca.youtubeskip.UPDATE_STATUS"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v5, 0x29

    const/high16 v6, 0xa000000

    invoke-static {v0, v5, v4, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    invoke-virtual {v3}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v3

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->abandonSession(I)V

    throw v3
.end method
