Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.32])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.170.1797958706971754711
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=TnTRimaa;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.32, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWdcEVEQF0dC9dYgvKUbVocvb6Cx8hftvZ+7DpGclbXFeCFmxahxJwHqL8sj9tXlGRc8FYQhrqmGi8ylj95XgKMAQIr3RWio/GH9NwMVQLSudcGJZZFTyA6KtRXNxdGEyeKqXMPfSe++ujM9D4SgRXjvgkJCS2U4EA5riLPQNE+KT17fP6wsx2GryOhC9Vi8AwenpQu0etgdBpNjRwYDb9zunOSwARaYs0wUyd1IDAjahh9OgZ3sXAKuojaLEjAYVVRcjjbqvn8s1tzR/2QcGRVgq+QbyfYbzGIGJHfCKva/2D9wsP7f+Z+yCSpHz5/T5v+XZH9koiJqO1NiDJ/RDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ODFPz0gDd9mmPosYi8X2WDgOywbADGI4/hYlLLfUjYM=;
 b=b6rVCdL0oDsabtFSNqZ+Tp5tsdAIaDtJ329aLZYEVPFLEhShEBV+c9MSnKKXz7PW1JTGofHDEIk+A+QhcUj9taCoGQUz+1QwnXOicRbzlnUWcxFt+bNiDIsjLDWTB/lgbyzdeFmLD3YbvASE43SxfZWjBhK0S/0ffPEhlrjZhVOU0r/pQ6lbeBLzCNW+RdYxgBvSWom2tgVfdxxJGHM1JurDTn/JJSs1n13QfMAKxW6FJHZ8DVoGVlXQUBIaNy2YvFMsmi+sxk/ySdKspezs4IqaGqNDZ427K4+/PfzT6dLYklEQXzVsF5RznknV40ZvNa2tTKm8hvNsKrpWZ11YDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ODFPz0gDd9mmPosYi8X2WDgOywbADGI4/hYlLLfUjYM=;
 b=TnTRimaaMgFaRNBIdp6sMXQ9qI4+MTV5jH+gi13XjhU8hnk0tB16HR3tBdZQyrha2Uxb0DExB3/uFOMy5Uw4q2VKQ9QwOi8//82Mg6iv5tzHEg9IDL8LpsS7Op0Etl4mCDNwKBRsajYz8Thi+kb4aa6ga5Ix4pA2IYzRJEC32Eo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:24 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:24 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 09/10] media: rzg2l-cru: Use v4l2_fill_pixfmt_aligned() for stride alignment
Date: Tue, 22 Dec 2026 17:57:29 +0100
Message-ID: <20261222165730.2453319-10-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: ZR0P278CA0006.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:16::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB12619:EE_
X-MS-Office365-Filtering-Correlation-Id: 65e58a15-db23-4e8e-28c8-08df604ccadd
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: N8Bxu7YnNiUhj6H8dU+SdvNnQfsWkZr18DX4Z2utuiyP3+IP6WoscejxjJowC31tbbJUxVleLfAFEFrk2EUr35JA4oyvDk28J63jktF99Wx4BCKOmKg016gRsL1QpfveHOSWJSj3K5BHyCbSpsVRuoUEVv/1CuiUW3PHN2EnTJKgEFqDvFWnUqD2Wy4QQMWdETWhdGlz2BGtEdGTqqBS7ng+kt5LbQgQO1tiQTMi9axuJmNXOYhWxIisChQ12I0zOdHE/Osqc1fDEFz7aMfq+SqcyPBV5EOm1cL+wQ3chr7g8vUbV7pHe7su+qA0I9SbT5+SwID/om0FOI7Se5w/sIUByPDSlq3cZAJMWUy1/AxSOS0p/1PPY8KxHU6IB76O1QZlm7HttAC9aHz1zHnp76L33LEiuX8ZvisH1TjMlpPBl9b3ctOwLQ6jQSJ98jxYaq+c03vEVeksyfWFULWkkiFpx7uXFyIS2/D9/7dpJQLhgJ+FHmAcOf5OblVTTwEtC9ZHCL+kg/wV8QOkZdk4Sy1Gw+uNUKP1KrDH2vA5VjYCDiMj+GDaDXoT6jtU5c1D5zrM8A9CvLVg0r8v6YRiAVSaeXaVYdhrfg/oPz972VH48sH6FpbEU+ByX8Ei2A7eVvBP9DdDHOJk4BQX5fyKiwWtzW2K/Cvw+hzH20nSjPFV+TbGeVaK8opJMqqIzeXvjh0qEs+BWCEZWFh/NyTeH93pI9mtCRQdY0yPYN8LCwk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qJoQKh/0E4cgVwHw79x9Q5eAda7Og1ZHf+uyFI8ekErcWD+xhPYiYewdnTdw?=
 =?us-ascii?Q?0TtvMLIEYLNCVY1X7GU5z2rfytlfejhp3j/8W+5G6ui7xHtOwiQlGDMwvQrs?=
 =?us-ascii?Q?yM3WXVCnLWiFqwt1tLNmvxRPRDelNUyxlzZIN6+g7m7lMp9tErxxnJ9Wt15U?=
 =?us-ascii?Q?CpU2X4uJGwyEHNctBTP32lJDp8d+Yi0POcAvWp/TtRfJCZzKairPwMUwI3I0?=
 =?us-ascii?Q?iZmDtaIFAfAlSXlylCYa7MNEi+8dp0zbzAHoFt+HxRM1Wph1w4StKXHLo8iM?=
 =?us-ascii?Q?y/axSk6JoQjhsAA+9R7dVPDzROrxY8lpzJu6owUoIRfBnmABvaPgfbKtwOTI?=
 =?us-ascii?Q?0lCZp0hE0S1HViQwrVoQww0vwie41gh7C0tK+4MJE3F+Zh/c7/KIau/FPg5b?=
 =?us-ascii?Q?ONdS/1tWZkcuQmEhFqu1V4JlgYV7Roc7Juu8SWDS9fcaLMFdEWYgcdm3HdYn?=
 =?us-ascii?Q?7Gx2jJQ6XBsefiyHZeSM/Z9WVNCCu/hd9TogRFQAW7QXMVLabEMBprcUDVI2?=
 =?us-ascii?Q?OqIExiAVoxQpv6Kb/uvXVoOSH5THBCr86r9t7goZQKlT5vY/LdE5qWSWNiKv?=
 =?us-ascii?Q?1duGdw9LTyjpA8ho1QtDh2utL7zgYWB4LBI62FmWbZpyWkpnrJYLEVrEyw1m?=
 =?us-ascii?Q?HWfevrPodUa7bQxq70x62r65qRultqPxoYXsBJuD9G/Dw4E/+xPWkoeOKYvO?=
 =?us-ascii?Q?mjAAWg/58bxvb8ddPIYxcjaOZjWMh7fwzluQrGNfgi6hrEToRBlx4nlUtIeJ?=
 =?us-ascii?Q?C6ALY33eOKY6/ZpyhSUeb9Lhsc8CHbNvIL/NX9adYjUkiZB0qVx+65e2s2eC?=
 =?us-ascii?Q?P4ozoezUbhjnfwlUenmlRzUF+pEgIXNpOJgFIBBBNjo4T6eXroI22jwvNzlr?=
 =?us-ascii?Q?C/adz06ZTDkChuxi/FzTsNDKnk0vkZBfaqKss1TTM7OZUKov1iqNcy5I739X?=
 =?us-ascii?Q?tPwpCh33WWlVOYd+VPzCW4PPuwEUum/PwnFDwhLoZtjwK+rtrG1+tOagC+65?=
 =?us-ascii?Q?kO/xcNIDOztu0jsm1IF5k9BWP6oW4j+yuZMP5uRvWET3uwXD0Axdu1bHZDDN?=
 =?us-ascii?Q?9/1P5/3K4gxrWZrSKBv7IoNu0R0+5PwgAdXlR2YFh9y7FgasPjd5ox0cVjN5?=
 =?us-ascii?Q?N6qLuONbYQ57Tx1ShRGBY4nnqjW4Y2NJPeVANflgXlwB+nCDKx/u4SjlrW2v?=
 =?us-ascii?Q?emVQ/CwGaF+x8Ci+cxJ0H7wLXcfzHwswhuY8sd53mc75qUueSr2haQ0nvGj6?=
 =?us-ascii?Q?PWDTeaf1Q790nk32bnkqMCES0i8Q5XwbReoUiYcZ+aHF1CMe9Dnwtqk+z4Yj?=
 =?us-ascii?Q?u+tsPRE+pvgaKCSDCIcRFVqZ+HWM3kXnDcJaXNnzT6yiCVB/37832F1rn0F3?=
 =?us-ascii?Q?CNEo6Gysyk/yqPtEfwPKMKiUO8UXHWqG5rdzjZfGGm9bpmlL7LCJ6b9nFMKl?=
 =?us-ascii?Q?b/evfPX6NdcGj7DLWpCRd3UgpiWlV6iLNk8JJmvcVFgLi0CSmxl49cQlI4Lk?=
 =?us-ascii?Q?fWERZROsAqsiyGP75gWQEkxGAC9Phtr0IKXkxkhVm0z7zAs0M1K/W4bDFv8M?=
 =?us-ascii?Q?d2iMLxWjMghl7MM53qXF/5wIXmjgbxBMorHY4eEl0b0wS3RyRB463ZFLkM0j?=
 =?us-ascii?Q?em3jWhkKOu9A/RELMJe5iIH0jK7ZmrHIur13qNAT+e+jGS/R8QqYleE5/DFj?=
 =?us-ascii?Q?2Mg/Z4Z4YrUgVv+H384lHaHwjRJ0+fE3yHX9XJF17pQ4/MyTIZ/IKN9oi65v?=
 =?us-ascii?Q?jWGZwGpXc4U1F/b8E9t+WcWBzbuJwpwHVja60Ud0XK70arggJGMu?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65e58a15-db23-4e8e-28c8-08df604ccadd
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:24.7678
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2rQ204urkT6V2oIB+V4RgbTllbzY7p5N6IgcWZZfC+yhj9TpXIXh0lx2i5F5xaJ+tU+Sov7wQ6c/WNyNgAmm7OX2WCnrBjxyGzsdksoQ6pVwPXNX9XhpiaysLlG9LZzX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:28 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25471
Content-Type: text/plain; charset="utf-8"

commit 4bcf5025452002ca0ac45dc6cbe8ec29ec0b66cc upstream.

Replace the open-coded bytesperline/sizeimage rounding with the newly
added v4l2_fill_pixfmt_aligned().

No functional change intended.

Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 10a5e0f77ac0..c278e4f300e3 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -941,12 +941,8 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_de=
v *cru,
 	v4l_bound_align_image(&pix->width, 320, info->max_width, 1,
 			      &pix->height, 240, info->max_height, 2, 0);
=20
-	v4l2_fill_pixfmt(pix, pix->pixelformat, pix->width, pix->height);
-
-	if (info->has_stride) {
-		pix->bytesperline =3D ALIGN(pix->bytesperline, RZG2L_CRU_STRIDE_ALIGN);
-		pix->sizeimage =3D pix->bytesperline * pix->height;
-	}
+	v4l2_fill_pixfmt_aligned(pix, pix->pixelformat, pix->width, pix->height,
+				 info->has_stride ? RZG2L_CRU_STRIDE_ALIGN : 1);
=20
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
--=20
2.54.0

