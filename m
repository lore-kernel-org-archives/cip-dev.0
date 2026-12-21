Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.38])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.52072.1797867281833386049
 for <cip-dev@lists.cip-project.org>;
 Mon, 21 Dec 2026 07:34:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=RRpLcZ0z;
 spf=pass (domain: siemens.com, ip: 52.101.72.38, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3mRbEX9vtPexmqwmnA761anwIlcX/Udf7Gin7Rfv34u71+pN+hLKStf+pOAUadUuUUwyavml6b5h3sPZ/WlIezHzn7JxdcaB/7BZYHHl7kbPNJKV3k3sfnf7rwHmyNRvvRXUW4qQ4qjbduF4FFFSjKa1fLSYlNU78KKjuVviP2Llo+7BCPbjLv3eppwe0GIDgDB/L/9PVRqfo/QF60EWBjVyad9PuxAZACgffXheouEH1RXpnmAT6IG7vipOGtSPeCXnBtyf1nLvkPwM6SrTA6Ou7K/GI6IGjxrs8+AAMIV4TBBVo/zB06BAZZpy/D2G/TUQtqGx8Dtrxec5ik+kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mkCin9HMIvYAY1bG7NLbE6Xl1V8GX1sodR0LGCyZM+g=;
 b=yPA9oVnpMLrP0Ebh0mCsRjZogFJxrfNLvIBFnQ5H7MiNQzYpIbM1OFtO/fKX0a8DrpUuMr73TsnC1bqLnfFzkfvm3rp3HsGQ2c1jdbqxqON/fYqgzrm4C3JbbGbQpVg9fRNadL2Ysj66H0OakSxTYQlVLgVU1xma9fGlZe39JbOfbC4NZCmlCiqwXUmc4bgRYBvQQr7ukirFO1WYrn2hgRA3T1LkMzGZObLzIghEZB7Uw9EtcdJ22V2uiklHoeEKv6ZjkRJ3/fpUA9KdUEzp6HJRTlYWuKKSXCwm3/gnB9pS00Z63e+bFtanqiLsUDonWb6D5g/KAL8TqBhSQk3kSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mkCin9HMIvYAY1bG7NLbE6Xl1V8GX1sodR0LGCyZM+g=;
 b=RRpLcZ0zyU6bGnjdV+0+a+Hba9dBmdJc7CDoKf7DPgOTJ9wis4tI0+ZwJwRsAD52Lg8wNPVfN9YmT9K3Q0+Lpk3hA8vtsEreTRpi1y1U7vfG2ZajeuEL7wfix97bForovFMYGd990jatVeJquOItbvig3gAJihi70rLXrS5v1Lg6SLJZZ5Q7G90wvF9QXP9xuv0ttOP4PW9nfZT7qIjeo85qc3RPpBxuqRziQKQY+P5aAGysGju8ecv34s0FnayRHbIt84jX4m3oXi8HXojSksCqddy5l+mluSK8Zjuxh9EkrOelP75IJHbDPy2os+nEFr8l7ygFKP6jJVvy4Tldwg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DB9PR10MB6690.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec
 2026 15:34:40 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:34:40 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v4 4/7] scripts/Dockerfile.lavacli: add Jinja2 and YAML
Date: Mon, 21 Dec 2026 16:34:28 +0100
Message-ID: <20261221153431.905532-5-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
References: <20261221153431.905532-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR2P281CA0157.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DB9PR10MB6690:EE_
X-MS-PublicTrafficType: Email
client-request-id: b0492fae-759e-410f-bc6b-132cae504145
request-id: daab4bfb-b5de-4d24-cd13-08df5f77edb5
X-MS-Office365-Filtering-Correlation-Id: daab4bfb-b5de-4d24-cd13-08df5f77edb5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021133027099003|261021135927099003|261021130227099003|261021121427099003|261021123027099003|18002099003|22082099003|55112099003|56012099006|261022115727099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261026130827099003|261028144727099003|261026140227099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Pm8qy4fPFpLgWtE/R7c032e+JR4M7b8BN72jH+QqsWpwdC9Kx3n34/I5XeHtCyyZnH2a3xNq6zBgfR+yx2JsNtsc8EfcKcB8c3lwTmHbM/1eobKdRfgWJ8CB7qfMApfKrQ/cg0Xc+sjPDqDA1DOiD6b4BrSIde11RPp1C4kLHSyx5TSbueOquK0aoBhwFXlUN8lhqypM2TbaGmWus82KDfOvsJF7iFIX6YQ5m/p+cwRXYntn9aefW7n6aVOacBr/loTjlHlKnH6/isAX2XuDlfzFHZ2icFfGdhnG+FbkHhRI8FH8Kbj8MUx3XcjqubtEx5HcjRImjsjiVUa9SA9NqUWSL7j9dKj1HqnnAgC5z7N5lFUHXYFkOituj05SK1c1qu73m2Mn4DfTZNrpnNGflJUQB2nG4WZr9DpXKQs46u1gfkSYv7S99QJ0G2grYMACLm9f/arRNprlbVslCGoCM5Vj+0E9FxPHuI1ZrH9a7i5sNKVO/WhdAHYah9j2qfC2qGUA/xSeHOy2mNgnU/8pWubXPBXMzanjWRZ06msZOJmFX97sU0l6n+S5p/HJnM2JvmnYhut4muImGNeCfcNddyelW0oEaz+uEZ74ynWr8DAOvsVG2N85QDI35kMKFChpIqpuF0gvaDRzD6TYvbc8cEpF1wTGFz2HOhVecg62h/Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021133027099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(55112099003)(56012099006)(261022115727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026130827099003)(261028144727099003)(261026140227099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6hlBLvqrBYql8eWgCoqgXHmWRXHr4P+2OdR7YAUapL+JEa2PqkEXcE91uUKl?=
 =?us-ascii?Q?GPizfCMQYol3E4LLF+vg8O7euDeljG292UTzURN6+Mhgu7ojYGoK3ptv/Ez6?=
 =?us-ascii?Q?XnW32GgYmolZwdqPZmUZZwXtegU04LE8MbfqwMBQxVHrgofP1gvwuAzY6LmT?=
 =?us-ascii?Q?2cCqnrInxlzNzuzmHQEUpJfo/0JYqvwUCKzWRG1r4qoQCNEELIBmJ7cHZuK6?=
 =?us-ascii?Q?YiXVZbKtXhNyuMA7fO+LMK03oG1/JojDkB61Dbjk6FmXoIr82ylx2hMM+jfs?=
 =?us-ascii?Q?qATLqJ8VynZSIeD6CakUkNwIQ9L3oLaOjbWb8a/J1JqTg+qC1xFIb1q+ZnhC?=
 =?us-ascii?Q?OPQtYs7v893HkXfoe7fyEJKTtzkXj8Wp/BufDOMdI34QzOJYF2LmaUk1xW0Y?=
 =?us-ascii?Q?PzLNgltqBbfc224dh3j1h2w/jNpWlR4/fIjocbnDaD49QLQXRNaZQzNer2hh?=
 =?us-ascii?Q?3SpacMvLqxx+CYyIPtA7tX+ujvLkTNSdBEsrmwKFb8QHc/fQqKBnMvUsuyID?=
 =?us-ascii?Q?hmNL6mqsHKboEQU5lyTMa28DIIh5Z/66wlIsNj6lsml5TixsDHZVMjYXNs82?=
 =?us-ascii?Q?erRZpiIrBdUgjz6Z9cGKEBI5if1yOs2mhZG3s5dHWcEd/R+FQDuPIdqPxFJi?=
 =?us-ascii?Q?9SVVu7GdeTNxGqSbbsc4P6v6ASjW48eF2tzwCUegdJ2G7zspXwZwpEctGGK9?=
 =?us-ascii?Q?y8Dky6KgQjIsZMC0da9Nk2HMLBgzuSeFaRLajrobAZmnMEpqjTWYRvQSLbmm?=
 =?us-ascii?Q?T1DOpP+EWmxiZD9h+5YoLww+N/Re+RASpUrMlPNrnMR48BZktDu88xtH6PtQ?=
 =?us-ascii?Q?JUDnBSET/EbwgYt3E3SWfvCRGStW/WBS38mfWOZDClzwwqkb2PnYvhVTkiCN?=
 =?us-ascii?Q?vVwglNYPnacgaNgTQRxNnIx+z6sMOEhpQ9UUxbo5C5sQuxHFBI0fUtFGfR5+?=
 =?us-ascii?Q?chk1l7gkvQcXzSpHL6C411yr8RlNrz2y9GEUrLzGC1PmxE0rNDmZgcH+cSLC?=
 =?us-ascii?Q?2elwKIeZw7I3u+5gpWtA/9C+vgKAePV5DfMvAOY81hMBMgZ3Q/fIY2t0L5el?=
 =?us-ascii?Q?DS4Z6/MUcxNlB3ZoyvQaMaRWwPT7zEwfvZeMpRjwGdydWWU33qfwHSDoHQBt?=
 =?us-ascii?Q?Ikc1eNNWo4u/aYy8YP+jE4Sq7EXndCzpKiE9jGDHeE8FHh+zbXlZGpxYnPxy?=
 =?us-ascii?Q?NEe17MXYb+Ka0k7PzdpURfU12XzBJwJeOHwAfylYNcQNxySng9EMnAoRJeKJ?=
 =?us-ascii?Q?i4DXBSap0OxOaFoypZEYwonfDF8bN1wP+jJV1t2unlWRu8kGUOzWfiXXCGc+?=
 =?us-ascii?Q?fpg1TPBz+b1TA9KAvVwSHBTGw/hqmBiK1ddMW69HRHn0K3oStUYFJ53wDY1w?=
 =?us-ascii?Q?LveaOUgBRKeGGLNTCTmImvtJQB6tGMQd8uvCN2ecD4oveeSWpvNBxzuUi8jr?=
 =?us-ascii?Q?MMO1H6mD0J5+1wyxEpFPJMYtgDtMD7FZLnBAWpHeEXV4huG6od9ZKDJmtHTK?=
 =?us-ascii?Q?Dgw8ENxiH1u73r9ptAJlQTGDul+D9hlF+HxuRBVGz3cZTGzWcYkG19xtFFHh?=
 =?us-ascii?Q?PgFZl6bvMRs5nPdiavP7h1XA/ttu5UKGgkxcj/ZoK7QcATABxv1LEeIj9Pr7?=
 =?us-ascii?Q?gnSOFaPR36s6IG1isi8BqNR6uKbFQ8K32gfz6btAzRoIaf8gLew3Ld+Iqom1?=
 =?us-ascii?Q?H6J9tiHpxS0K2I30Pp4kVVlfmFDK93U8bxzatuhLXY8fuBQdUrMGmucvh9mn?=
 =?us-ascii?Q?teKcc/R7IoUi2/GdjT5NZmeGVY0USa0=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: daab4bfb-b5de-4d24-cd13-08df5f77edb5
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 15:34:40.5455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qxmJMXFYLEDyqW3LmDwqyRZt/LD7S8+GSTdZFNOnvhRlmDS2c/iUosp21q5Gkt47MluyUn+Qcv8tAhGSqvJPjQ8wS8/VsZ2QCsvUlaFx73s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB6690
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 21 Dec 2026 15:34:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25453
Content-Type: text/plain; charset="utf-8"

The LAVA job generator added by the next commits needs python3-yaml and
python3-jinja2 in the lavacli image.

Rebuild and push the image (see lavacli-container) before submit_lava.sh
uses the generator.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/Dockerfile.lavacli | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
index 763ed4dd..9bf03b1f 100644
--- a/scripts/Dockerfile.lavacli
+++ b/scripts/Dockerfile.lavacli
@@ -14,4 +14,4 @@ FROM debian:stable
 ARG DEBIAN_FRONTEND=3Dnoninteractive
=20
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends gettext-base curl xmlstarle=
t lavacli
+    apt-get install -y --no-install-recommends gettext-base python3-yaml p=
ython3-jinja2 curl xmlstarlet lavacli
--=20
2.56.1

