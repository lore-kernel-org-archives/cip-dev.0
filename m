Received: from TYPPR03CU001.outbound.protection.outlook.com (TYPPR03CU001.outbound.protection.outlook.com [52.101.126.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20324.1796907823722527037
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 05:03:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=LkvGwymG;
 spf=pass (domain: siemens.com, ip: 52.101.126.52, mailfrom: gouravsingh@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KK0qFXpZbzfkOVvuXS/DFu4mfa7p326dxJWcHFd8k8TCTemN+3YE/MrKbkKgXnCFD2Eqz6iVFugPdLmm2pwaSpKUG+yi4ERY8KeHUw76n7tyLPmbW+Y/3X1P2sjJ4vH1pLeSItWCg8zR5DkMSKvJS5ftKOSHSKxblnurvRl02OxiFeaGaDpsaW+ypN+Bgi/WKe1Zs/1ns/9kQLEwyJgRvnu9f5KwxBeR65jUpcnc9PpzvKQBKwb+9n77qGSyQ32kuhjNzdxDo8Mvfj0nmpnH4aPRLj2lDX9u/LOOtKZ0jLWUhAjlGrr+2bYtUZRafTzUKmq1ehDGBXW8wVYK+5HGpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y4BUK2ICUHYv81sj5Ji+xolMyEu9ykHesGas3S3HYgI=;
 b=FlO6pVAeY/qUX6AejXjsCtfTTLMkVslCNEM3Mi8vcA4FSS8TZAlJMxb3nTAUkYco1u6dg3rV0VoJ8YCqo/FMzNTuUbv4vK9K/ctZ3iJyRcpbVbZ7lhNnN/A96rFrt5sMXZ0h8sK1BVfWtZpUpvZ7NOQCfeTPvDjsFEYpFJ9vZbc0ZSaHuVLqxqhsdmRtdfLs974yDoEbRYbWHyxKn5+myPKH9x7motxd/9DVU9gDw3HUBJ9yKZ8AuOCTAuvf5rN23MVXxTPlVnm2sUSKzPzR6yihGShqE1kTUe4rDl5pquXveMs+nLMItGh7DAOMqD+6SZpimiFkGlqWoNo4nQWMxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y4BUK2ICUHYv81sj5Ji+xolMyEu9ykHesGas3S3HYgI=;
 b=LkvGwymGbDvFsOa1qrowRo0RWzE5oHm9NLiy2Neu4g0c8l2GSPaKKg1GOAtkIJXWRdGq2KQ481wr1nIjPNMnFK8PJBWGCsuMDkDEcrD0vtEqpByR7mwkcIl5z/8cpVoG4LMo7WE2va/ZQtkukRlaOgGidj0oaJQNhQBuWoS33nROlAh/p5abeDraQ9YwuR8SCFjF2M5xr9WxtsqiYnKataJmztXO7j+CY/nlnoZYyW68RI89arLPsemLkpwT6vL9m/mJGjdNMrM701stY/PRI62l6rJ6JDbCD3iAXP+YgK3x+15gJ1yuCINafPNg8zUJLX5OwqD2n2pQbVX19OoPhw==
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 (2603:1096:820:85::12) by SEZPR06MB6641.apcprd06.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 13:03:37 +0000
Received: from KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d]) by KL1PR0601MB4697.apcprd06.prod.outlook.com
 ([fe80::f0fe:9f43:b3e0:4a1d%6]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 13:03:37 +0000
From: "Singh, Gourav" <gouravsingh@siemens.com>
To: "cip-dev@lists.cip-project.org" <cip-dev@lists.cip-project.org>
CC: "Kiszka, Jan" <jan.kiszka@siemens.com>, "Gylstorff, Quirin"
	<quirin.gylstorff@siemens.com>
Subject: RE: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6
 remote session idle termination
Thread-Topic: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6
 remote session idle termination
Thread-Index: AQHdiKYxXbjn2lmjtkmdGRcYdgkrIrdWPBMw
Date: Thu, 10 Dec 2026 13:03:37 +0000
Message-ID: <KL1PR0601MB4697A3D0FC85DA4CBD10AEA6BC542@KL1PR0601MB4697.apcprd06.prod.outlook.com>
References: <20261210125807.350053-1-gouravsingh@siemens.com>
In-Reply-To: <20261210125807.350053-1-gouravsingh@siemens.com>
Accept-Language: en-IN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ActionId=9218910c-6c58-4def-aaba-d6be6763a2e2;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=0;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=true;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-10T13:02:18Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: KL1PR0601MB4697:EE_|SEZPR06MB6641:EE_
x-ms-publictraffictype: Email
client-request-id: 411eb642-ec78-44e9-bdf7-d59eee29d8b5
request-id: e81b9dca-fe76-4d38-b7c6-08df56be0148
x-ms-office365-filtering-correlation-id: e81b9dca-fe76-4d38-b7c6-08df56be0148
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|6133799003|261009223027099003|4133799003|55112099003|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261102130727099003|261102123227099003|261022115727099003|261026130827099003|261021123027099003|261021133027099003|261022075727099003|261021130227099003|261021135927099003|261021121427099003|261022113327099003|261026135527099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: CaO4TZnyDD5ikaMEb7zU7wzO3nJ+2XPVeHioP4B78OIcoLj8uytz7kfSeSHx5hs+AKPLyagKfFIJ5wGJAGYkSMXfn3jM/Huzf2SEx647MHJLQ67toCEqzTaf4oIX019qAVjKYL+k/Okw2cEkwYcbQjHagJLW4AKz7YdTRnOn1cK1l2Ur3fD5AVDGjFqrnUOHpo93h13sOFEbsmIr6w0qKl8HtiGivYH4cjNxvMVMHU8n1XocUxFpDg3nUd9KFYiYUIzsRHMciVq/YrFkTOzGVnRsCq0yntWYjUkMyuBZUtf2MPe8l/A29Ky8tuFsha2nEJbcrOidRrD6QUGtvzM90QToE+FB2j5GmrxO/WzzWHOiGBFEIKwCUYc1ndoqUrrY3aqb+jX1aFO0Shqi4PVTtVBOYt9nHsx/7a+MHJWr1MVZ8x8WvB5Ofe/betnMKYhvpO5jE+b76TImeC8vlAXWNMAKecV1AtK4EuKHVo+D1gL6p6giSIOabAzN9pUyLBb+CLMdnsKXv8m7UelxfP8QZmFXqVdSLeTHVQ3odmVkPTAWOgliWzRvvIqt55RQXn1vtbDiovEFiN8Lesej/KFqdrA1LxZo9wfVfb3AnOndYkUyDFUlgq2fiFmOWQC7gpjY53vwOlG8NzdhiJi9KAbgtPy1qfnQWKL6pq+ol5MVsFc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(6133799003)(261009223027099003)(4133799003)(55112099003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261102130727099003)(261102123227099003)(261022115727099003)(261026130827099003)(261021123027099003)(261021133027099003)(261022075727099003)(261021130227099003)(261021135927099003)(261021121427099003)(261022113327099003)(261026135527099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?X3ranRURb5Kq6yWDrrBnz4H8zvl2ZLM9V9jsnTyHgyHVuOM48YWOHfAXfEJp?=
 =?us-ascii?Q?z5xOn3Ig6IK1XT+RPxQp5FeTdqHr9mxn8LW5fnO42INhbo72ofyNkOMEJoNR?=
 =?us-ascii?Q?Q8RyIkxD2R8pL0hSORBFBmwmI4pOnYIZbxzTeFWCm16n1aFxBGJjRrKqcxH5?=
 =?us-ascii?Q?A/HmbaEY7Zm5LtINTE5CpWNNd34JYjaxRDDQ4SMH6fZxpy3FFhWNroX4eyeD?=
 =?us-ascii?Q?EUTdoCQ5LphPEjCqn6QGg1wiK/lAh5pI2K+VmTgp+Ob6IQZXIU5v3NmYglcw?=
 =?us-ascii?Q?KEGwFoXcfBxAXnftpw+0pVBu32DYhs1PwYXw4V8xCNATChLkwJLACJOVaU7H?=
 =?us-ascii?Q?hKUvuRLqHG4QPy4g6qTDQuNdytBtqY7yOvWAnBFk/4CN4wN2YUtDWnCR4HPf?=
 =?us-ascii?Q?tvRp/Mwf411qWcAEFfxOehdExkIG7VEbmzlt7ZHgGcE4bGVLmJNCMv4Z6Xm+?=
 =?us-ascii?Q?3QlUwKa8b9Mkigu719BikY8nYCjl2cB+SCBHukbuv5oSG1/hJeFci/Uy4z4g?=
 =?us-ascii?Q?nD8mojQwhIyW33YO04GxTxSMdXT3/3bGN5hlf1566w7u4CbWzHVRHf9UNtSN?=
 =?us-ascii?Q?O6PNw1nXVqamFHD+elq4+0WZsOhBlventQQ+nbcbmMwSiXqoUDU1UQ6Q2nXc?=
 =?us-ascii?Q?g3Ojcg60gbzCs4JlPR47JFhMHNfGGhdCLGpytkrCqzcj/r/YjD8YGgj6UDuJ?=
 =?us-ascii?Q?pWBhyJCyBxqzhq4MmV0qHqnpEpMRyFuFrcUd3i5PcyrU6GM2MLBqOoDO6ZiI?=
 =?us-ascii?Q?wAnoqO93al+7e5MnpQ4L5YQkzx7xixZ+6sX0iyWv7LKNOveyjcbKJ87B5uJF?=
 =?us-ascii?Q?juNKrNpnMI+QVMrAOi5ktExBEF3tFJrSCmb5Mhsm/NShKXDC8js2qYr8kFoH?=
 =?us-ascii?Q?OizqxuCMsAExb3/7EPVfDfjIPBfQbFc/a0a/kq3urfcd6PWoz9Sd2K33Fsa8?=
 =?us-ascii?Q?54DW+AuwaPy2/ERq/L7tsG+O6721tK/l55KS9w+R79k/DBn4UAdAsCBxZLag?=
 =?us-ascii?Q?yP+3s4iLhGXC58eKxjVHKXvKU/Y9scQv9rO4dKImDMtJkVNod8fpt27EYEId?=
 =?us-ascii?Q?T2Oe1fZ58Zr8g/CsqjsRIYuSMaaENnqJdR8+M+NLQ2cOR0ox8Ldd8CtlB8rn?=
 =?us-ascii?Q?/lqrcvLgQxJbRS8lJbY7eeD/qjVR5sTOmMGwJzqNg5Osxiw6N7CSR+tFuaBa?=
 =?us-ascii?Q?56hXlvdcTiaxWI9scNdwIV/xCH6+QNwkrkn2p22YuphlLqp+I2O896ikBlQr?=
 =?us-ascii?Q?236OK4q5DwExMLz5UbuoED2j2S1K+kHbBozYN08N/UHtLvRtKU4T39aV//a3?=
 =?us-ascii?Q?38U1+viUkZRNDNW69QS2YkooqoYtGkE3jTNPFOWmKzfCIEzydFWL95VK2VSB?=
 =?us-ascii?Q?YybBQ+UwsAAe64YYo7gjoWdGrFuQGaoyy9pASsPbdb2vIYTeCyoCfS2lVr1x?=
 =?us-ascii?Q?lm3U5FMH+VzTROjRG8V7m9/gxNIvpjpBQTqszmHoKQ0kQuuWZ4DqeGyfoAMA?=
 =?us-ascii?Q?WqvmW9pACEdAqL5zBQWWuBdArHldfyNb9IW4DrB58fsX0b7Iy0wHx17Y6Upz?=
 =?us-ascii?Q?oirqMwranD8d+W3E0kx8P8XAdwZg6y5gUcQQDikYtbvV/W5ADxgwgcuok8tD?=
 =?us-ascii?Q?uMdVTYg3rNX5xOjExhsbExN/AN1FDviJyJhO7im+52euKyauXFQgRvPSiAxm?=
 =?us-ascii?Q?qU9Q5LkqFagJsfnao6kae62FXxqNB01JAKaziHBzD0n114pudU1RfgspzKCl?=
 =?us-ascii?Q?U5XrNqd8lg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR0601MB4697.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e81b9dca-fe76-4d38-b7c6-08df56be0148
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 13:03:37.4747
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: enL7zP3BbGqz5kX5nvhRdyQgSAOxvWVSLoxlxESc5jXg+Jif+yn4d6fTV1zzMywmkR01e3S4FcC4PGuI3popzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6641
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 13:03:53 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25321

+ cc Quirin

-----Original Message-----
From: Singh, Gourav (FT FDS CES LX PBU 2) <gouravsingh@siemens.com>
Sent: 10 December 2026 18:28
To: cip-dev@lists.cip-project.org
Cc: Kiszka, Jan (FT RPD CPC) <jan.kiszka@siemens.com>; Singh, Gourav (FT FD=
S CES LX PBU 2) <gouravsingh@siemens.com>
Subject: [isar-cip-core][RFC][PATCH] security-customizations: Fix CR 2.6 re=
mote session idle termination

OpenSSH ClientAlive probes detect unresponsive network peers rather than id=
le users at the terminal prompt [1]. Consequently, the existing ClientAlive=
 configuration fails to terminate idle SSH sessions when the client host re=
mains connected, leaving IEC 62443-4-2 CR 2.6 unsatisfied.

Fix this by replacing the sshd ClientAlive configuration with an /etc/profi=
le.d/ script that sets and exports a readonly TMOUT for interactive SSH ses=
sions. This aligns with the CIP security test suite expectations [2].

[1] https://bugzilla.mindrot.org/show_bug.cgi?id=3D2627#c4
[2] https://gitlab.com/cip-project/cip-testing/cip-security-tests/-/commit/=
13a574222450323951c4ead8b02bc8f3d4b231f4

Signed-off-by: Gourav Singh <gouravsingh@siemens.com>
---
 .../files/ssh-remote-session-term.conf                |  8 --------
 .../files/ssh-remote-session-term.sh                  | 11 +++++++++++
 .../security-customizations.bb                        |  6 +++---
 3 files changed, 14 insertions(+), 11 deletions(-)  delete mode 100644 rec=
ipes-core/security-customizations/files/ssh-remote-session-term.conf
 create mode 100644 recipes-core/security-customizations/files/ssh-remote-s=
ession-term.sh

diff --git a/recipes-core/security-customizations/files/ssh-remote-session-=
term.conf b/recipes-core/security-customizations/files/ssh-remote-session-t=
erm.conf
deleted file mode 100644
index 171ea9b..0000000
--- a/recipes-core/security-customizations/files/ssh-remote-session-term.co=
nf
+++ /dev/null
@@ -1,8 +0,0 @@
-#
-# SPDX-License-Identifier: MIT
-#
-# CR2.6: Remote session termination
-# Terminate remote session after inactive time period
-
-ClientAliveInterval 120
-ClientAliveCountMax 0
diff --git a/recipes-core/security-customizations/files/ssh-remote-session-=
term.sh b/recipes-core/security-customizations/files/ssh-remote-session-ter=
m.sh
new file mode 100644
index 0000000..566f237
--- /dev/null
+++ b/recipes-core/security-customizations/files/ssh-remote-session-term
+++ .sh
@@ -0,0 +1,11 @@
+#
+# SPDX-License-Identifier: MIT
+#
+# CR2.6: Remote session termination
+# Terminate idle interactive SSH sessions after inactive period.
+
+if [ -n "${BASH_VERSION:-}" ] && [ -n "${SSH_TTY:-}" ]; then
+    TMOUT=3D"${TMOUT:-300}"
+    readonly TMOUT
+    export TMOUT
+fi
diff --git a/recipes-core/security-customizations/security-customizations.b=
b b/recipes-core/security-customizations/security-customizations.bb
index e5855a4..68c06a4 100644
--- a/recipes-core/security-customizations/security-customizations.bb
+++ b/recipes-core/security-customizations/security-customizations.bb
@@ -16,7 +16,7 @@ MAINTAINER =3D "cip-dev <cip-dev@lists.cip-project.org>"
 DESCRIPTION =3D "CIP Security configuration for IEC62443-4-2 evaluation"

 SRC_URI =3D "file://postinst \
-           file://ssh-remote-session-term.conf \
+           file://ssh-remote-session-term.sh \
            file://ssh-pam-remote.conf \
            file://ssh-hardening.conf"

@@ -31,9 +31,9 @@ DEBIAN_DEPENDS:append =3D ", libpam-passwdqc | libpam-cra=
cklib"
 # Append systemd PAM package to limit concurrent sessions in Debian trixie=
  DEBIAN_DEPENDS:append:trixie =3D ", libpam-systemd"

-do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/"
+do_install[cleandirs] +=3D "${D}/etc/ssh/sshd_config.d/ ${D}/etc/profile.d=
/"
 do_install () {
-    install -m 600 ${WORKDIR}/ssh-remote-session-term.conf ${D}/etc/ssh/ss=
hd_config.d/
+    install -m 644 ${WORKDIR}/ssh-remote-session-term.sh
+ ${D}/etc/profile.d/
     install -m 600 ${WORKDIR}/ssh-pam-remote.conf ${D}/etc/ssh/sshd_config=
.d/
     install -m 600 ${WORKDIR}/ssh-hardening.conf ${D}/etc/ssh/sshd_config.=
d/  }
--
2.39.5

