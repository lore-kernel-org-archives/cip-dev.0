Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.14])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.176.1797958699738433139
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=rcFub3m6;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.14, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ECVktAVfsQhvnqYKxL6nMEauo53/CNo4nBH8Ur/1WZa/EeucSR41eV/Ku5HpTNWKy2DWjuZFioP2r67aBdE+j5e/W+ZUG+bMJDfQDM+M8cgrsV1j1inbLxzVTIrpPkfwxh0ShSCiyO81z+JuQU2uoUVOXcNy9xvGoUerOTkyxbU8lqqeVnDZUPW2sxh8CxQ+g/+I+tAMC80eIHEwS0PmdhaWVnQz44GSbcMmf3Lw4Hxg33a/1nZsxfwEp3wpGy7fBUdxWbXeY+gNrM2OchviXeSQkFHlUS4QnGIPwBL3yfKpmt2GLCANZdU62x2cKcKneIZALw6K7k1gVjv2YPH8dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHexcjXiO/5luoi51wGjbuKYTbd4l0jeXdRDpW4GS6Y=;
 b=C996x+0eNrVX1Livxtp1x2b8Lb6ynIIj9jOgvkRb7dqJHRvEhYFBqIwwyyuf5fIUAryJzHxgeKTrP7d+jcayhHIMUUr2a2TBK+bBUWZq2iFF3n/WQ8C0WMSlK+/TjyyHIfTi9IH/rz4tqal8LpLrQvQ4q3GnmJ4/5XTH26zewB0tmbw1pjZsXEmFj0eZVX69SoYnrC1H0qB6eZJtAALlH611w0H6jwJLw8V9BfuKTatlScH68/tH11cF1ZhDVZXEAOmtJc2E9yBLkjarQ+tUFt8Vp3Ng8K+3RoQG6xQyTxy0uQykt5FMCD4xdWYKq1OqGPh7HuqIjXX7UDnCDdBkbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHexcjXiO/5luoi51wGjbuKYTbd4l0jeXdRDpW4GS6Y=;
 b=rcFub3m6E+R2Em5tqaycHGvgC9kNXcMTHtmGdU8P74H9/X78/1+4djExfCPMeaRu5+KevkNdLdbVlTbqxl0po313lOJtd3usUJ3WAxMAhW2JgXjmoeC9wYEB83sjLEL2+gKUBm6o86CYIXYH6k8PJbAwGiC6XJCFjgh4souQB6w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:15 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:15 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 06/10] media: v4l2-common: Convert v4l2_fill_pixfmt_mp() to static inline wrapper
Date: Tue, 22 Dec 2026 17:57:26 +0100
Message-ID: <20261222165730.2453319-7-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: ZR0P278CA0006.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:16::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB12619:EE_
X-MS-Office365-Filtering-Correlation-Id: d87e73fd-bcc0-4362-28d2-08df604cc569
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261102130727099003|261021123027099003|261026121527099003|261028144727099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: K7MZdehZoc+qHYRSgPbY2AOrg/KJLYiKOINiRDwlsFBtd0J6CRV1Y5gAb7SIy8iR+5IG3C4GnsBelSFTndo1njlTv9KmShELi9A2wm1WP++jzMzo9k1NS3HrD7hNfjctojX/GKHOZxNiP0spc58wkgQQ5fTiL3MZWBk4B/EVp1y0Wrz9PXIbUJl75zY0FtRlrioWe9wmdqlA4hRXc+F9Nk7KYHFNm/N0f0NISiokHb6DTludukLzumo2S2bQu0xlf4JR51S2L75LcfBVoxbzKmDnzWna93IEweu1zW0+dhTSAfm6AOfTv2o4sUGp0hPJTOw0Mvnn+HrKaSwyD5xL2jrVblgefwocNWCpIyfa7oMQLCFCwen8DxASgbYmFsmMU2qbskWUh6Uoy8mSWAYQrdt6ILZIRncfh2j3xSGis6IUSyf6jFDG2PW1WkT2365TwuHOFzdR+IH2nGANtllTXrzUaY0OQpgTaIkwyNPuRlI93oppFypDpL+DBgYkm3AwB9ravVPvHO4che8UZ8GzC9GYaEqXvjDgx03xPWtQ/B+Bod2RKMGPMIRzcNb44RezlUzw9uufyLIceF06RBwFDLygLFOa2HCLZsLecgVdaCp6fWjd6+LCEhuRCiSup8tFYP42RlECYjofrwRA5Lof2IGWyCbLYuDSmL9Fn0tVWHu+oDvNNilxHc196hPu9tDL4OPgOcqAzcOK3T4iK3w1XA/DirulcaOlMDuDymQ+9XA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261102130727099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DMDycHG3CnS59684YawphjJN/cLwmgG5jBDew6Son4b0O6B6GPK7i5XAKIj/?=
 =?us-ascii?Q?5w5mRSHS9H0rPrcwuRXPjQgIzYqt/YLHIZxiCOJneKy9GJANl0pS7zCsWrTY?=
 =?us-ascii?Q?QavQMXIo0DYKdGGfvyTZahKVN+/hM9oYmgnNlfbc+K8KuLIXt4HlFS6dVq8h?=
 =?us-ascii?Q?9lgCs0Qv7sBrdduqC3Q53Tl6d4H2fjtgkxuNkStiUTPNODwcfqwwirKgtJSK?=
 =?us-ascii?Q?dXjp41mQA7G1ht4euXeyr67AbqsqorgxCA/rtQMf00z1EXnON5QMwAxeceZV?=
 =?us-ascii?Q?fDd+G6lQnqt6DeHgPSJP37/Lqq8Ls+GyRHLHN1cYsUvLanaodbK+MstFrbxY?=
 =?us-ascii?Q?UN4vEg8stgv4TS/cf84EO7Aphv6e3bm4q0w9Ga0CYdLvDRSsclUSVLuS2P2M?=
 =?us-ascii?Q?A/NKRADj1y9cfj1Uody7WS3a+h1JgBOPTydz5cUgX+rbt7C8v5+gwOmkqMGR?=
 =?us-ascii?Q?JWMIBaybMVrHY7nXuDbEuJgsm2BkAWcF5O3yf2oyfirPGCDnbDZaT0AKL1S6?=
 =?us-ascii?Q?p/5ZAq7+4zudbl21MLi3z8w6Iw3lP+h1b+nuKYT95g7mvobUeujsvYmClthc?=
 =?us-ascii?Q?cSIbhzlsgmtBgtmC/i2Q0AYePYfz4uPh6U5t1NIB5oSEMQ/YUWBymhsWDqcz?=
 =?us-ascii?Q?E3kaPSCMkQerli1rQDJkRz7D4XeNfm4IiRxXKHxUCWe/1rompe+0HTixNkWg?=
 =?us-ascii?Q?AjFmYxf3JVKe+aSjAdV4DV+J4uVtwI2YYMqH3FlqxBUSFbTN87a2ULyBDEUN?=
 =?us-ascii?Q?coiwJ7Cu9JZIknTcKE507bjwbjAMh9r64MzvaRghSBiM4TWdsf2dzWgd7nk6?=
 =?us-ascii?Q?RJ44J+jo2k6hOoREou1M7DK/cuGJppD5t33nLWycTPLVH/zCiis918R6uN5V?=
 =?us-ascii?Q?TnEMaoHEvCIRjCEDLFNe/yB3hQMZ617NvKawq/57GpybW7EpLyGO90UOUc+g?=
 =?us-ascii?Q?RwLhd/lqA9ckw4GXJTR+yrXMVf8Bag7tEqid5bkk3gIpzJzD8G9dBQyQj9kV?=
 =?us-ascii?Q?BCcAruGo6e0ltWcHRvrHNW8zpiL9pyeRFMJGQBUmnpqB4fWDRybokvYU6PS5?=
 =?us-ascii?Q?70Gw/HcRUX52b/kvjjVXP8PV+RFW1nqPNWAmdmwRXvJOWYiPTv88qzm5inWT?=
 =?us-ascii?Q?ACfxY2qN/JCIH6SuW7PFuQ4rox+GRaItDanhBBQqUGwKT3uIFxxMJX0NJ6jz?=
 =?us-ascii?Q?u+bYE+m/q5Ga6ve+tj2h6HCIeId5LGcQQmy4oNhBpJfpuNTSyMBsFUdzu9YF?=
 =?us-ascii?Q?k9OkP0fy55QrARuBIXHMQz7pL3N0RYpmPGfVIUklOrBY6nQMbDQmjdQtT2X8?=
 =?us-ascii?Q?T9SEsY6N+Ti9quzfFhYu9hPJZgw52re+cU4FBYoLZ/JO4xJAFbtthhoZQTjv?=
 =?us-ascii?Q?IfW9MrPe6VwUVpboblNIsN0EJg8DA9vJA6NmQI8BYurDoSpAXS+ZonTOcVRb?=
 =?us-ascii?Q?l22CbJLsjq7d3fWfTYcRx1LusFYKcdFuBl9voR7W+R5iiSWMiR8yXi8lZUTa?=
 =?us-ascii?Q?M5e2E7efGniHGhBu7cDsxndHiXdrF81wS1py4WhfLp+UUvHCWZh+Wa4bPLJQ?=
 =?us-ascii?Q?dA9Igvdr4XH8JccJXp5a8kDbmUjX7p1jM23tySyNMoVdxxQ7q0q0hpNtAbuP?=
 =?us-ascii?Q?BGvKkFYLLSHt62/aUPtQ5eHdPLUZ8MJXYzyUohkRiDU2mQ+rLQ5bpiEuBJxl?=
 =?us-ascii?Q?D3wJsRNGzZx/qQeiz3gNXmsYCL/F14pbNGSuENv7ju1IGwv/sQBbAIC4iips?=
 =?us-ascii?Q?rhOytU18VouLV2FFg/YiIGXvGOZa8egl5G2kLLUJu54dtw4lwmyj?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d87e73fd-bcc0-4362-28d2-08df604cc569
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:15.8469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L1qBrTIi34Alr8cRPtfuUNNyrgBNvfRhuYpI81e6qzzJDL3XZC/ATSFmDoJQuvyOqdID/ZAAqk9nI9h/saLt+VwjnN5RvAWMNE8HEjIFjug68xgQz/FEyj6SLxeUAFAT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25468

commit 89ee42c3fac185eabe991399092dbeb82783f0d3 upstream.

Convert v4l2_fill_pixfmt_mp() to static inline wrapper: drop the exported
v4l2_fill_pixfmt_mp() function from v4l2-common.c and replace it with
an equivalent static inline in the header that delegates to
v4l2_fill_pixfmt_mp_aligned() with stride_alignment=3D1.

Reviewed-by: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 8 --------
 include/media/v4l2-common.h           | 9 +++++++--
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index 7e69a76d33b8..ec542e15f0e5 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -444,14 +444,6 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format=
_mplane *pixfmt,
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
=20
-int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
-			u32 pixelformat, u32 width, u32 height)
-{
-	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat,
-					   width, height, 1);
-}
-EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp);
-
 int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
 		     u32 width, u32 height)
 {
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 01e9e17e1c97..4b588fd900e3 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -519,13 +519,18 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *=
height,
 				    const struct v4l2_frmsize_stepwise *frmsize);
 int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
 		     u32 width, u32 height);
-int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt, u32 pixelfo=
rmat,
-			u32 width, u32 height);
+
 /* @stride_alignment is a power of 2 value in bytes */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
 				u8 stride_alignment);
=20
+static inline int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfm=
t,
+				      u32 pixelformat, u32 width, u32 height)
+{
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat, width, height, 1)=
;
+}
+
 /**
  * v4l2_get_link_freq - Get link rate from transmitter
  *
--=20
2.54.0

