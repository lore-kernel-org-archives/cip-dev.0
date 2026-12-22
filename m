Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.10])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.211.1797958784978770298
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=Yo3ansuW;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.10, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZDffgk/BgiLuZ+JvrC8sko5Z/lvN9YpUvhZKfaQbdO5sqSI1h/9z34ko+M5k9IXdR7zaw9R/im2qTSrhEiiAFwG6H3SidBF+ud0THQX9k6l6L06+/9CnN9dLJjJOpvGypi18i066HVR60SQp4WDn5arQOAqwaeAczK9QsCgg3QG4H21UEfkIwJKo729qVOQ0KAGQo7M/Pyxb1vhGGChulabdL7FJPcnGs2eShyM8qw0KUOg/5RKAa5WKegBirOYH9HNj7sevuu76F0OiuJjLYOlRoDLe7e/vwYLF+bRtbzYb2VP7wO7Sa1UTVFn7QZYVHjOBnZtu5zIsvM2BSXlP6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VeII2nSBPVlmsG2zNN7M61fRQl92CiLlEeN4/cve4D8=;
 b=dPzND0wOv2nXI7FKiFkKkeOxqu+7RsJfjPG5wB83xuw8A46YzE/IeyM0TteA2EaEAlCIjkmoMt/jSjVgzeeFie06buRjhBHgW5AmRZ6Un/pQTWVxrfFoXqDeVj8ou7bIUH00Gt/7T4vOV7VFIM0WR9ncicElanAC2bFJkVqLcsU0SQBwJpv8JQtqB4f4xIoczpCK+zhzaSIynYpIA53rAp9bOkPh1w3ezfgZpfypo/VZXa3o4/jB+APPTlLJ4TmEbjN6tZsY7HVl06qKwsgINvwSoH09A7j6FEbEhjrFR5I192FwN992NFjMIWPSY+pnEoVTemjuJAJMX8ivU/nqOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VeII2nSBPVlmsG2zNN7M61fRQl92CiLlEeN4/cve4D8=;
 b=Yo3ansuWOvNKyX9X0rxzWuAQ39YJwYYj8mCebgLRMzKtplWu8o6WyA+tfcq48hF6PYaota3IVecP4uAl4BlQjEz213rC+5gDEn/ETAEja66RyjjqC2Qr/csEaBZM338Xvk0P4jBZV+PqCkWH4xj/EW/6aptMlFwbXdVGfajNMis=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:43 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:43 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 3/8] media: rzg2l-cru: Align bytesperline to hardware DMA stride requirement
Date: Tue, 22 Dec 2026 17:59:00 +0100
Message-ID: <20261222165905.2453505-4-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0439.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::12) To TY7PR01MB045388.jpnprd01.prod.outlook.com
 (2603:1096:403:405::18)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSAPR01MB7398:EE_
X-MS-Office365-Filtering-Correlation-Id: 7bd1e35c-d18a-41f5-bfeb-08df604cf97b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: pUreOczgFDkt0cUDIL7RmroC8FQWx/ryfGqcevnwlDneb8oahjvD5plPBHIspu5a24ndgOflHaGyxCvyN3K0goDbEKaFYxTpC+Z0hQHRm5qeVzhZIkS6U6jm13JA4QvjyHKxxdbi/tzNZznR2EwpxPLlH0BXy3L3QTAAYFsv9OF0uJb7kYf1F/5K/IzhTHzn5gC1XbHSxSlUd+Vq4I2KE/yCuNGeB5RP/BB0ztYnPsJTkSBGHY8HlIsb0fz/z0Gm28rIbhUUriwXPXFqf7JvbRwcFufF8bcAcIh1kxXjJzBazQuQnbUx48MS7P5Nlqs7Q88YCoiwoZLzoM+9OzIlPsSxzLICQ7sG26bYzF9ylAwEu13ucJddYyS9TVeRZCdsSBn47I4MPLKk9b5B+F9eMFwySiS2c+PQnvGwhHf4AiS4yonsLJpwqiYxQmBPI1mFi2JuZg0UZPNq5IdYIHpEvBfS9h/yn+VCZFh4haTucK5HSYV0amTOGwtWo/mx6cf/fLkHxmXnjvi/2+4P6ABk+GJdY87evuQPyQOXK7H+IuuiHOqhWeuNsut5QSjg4pWtt3rrKwsflDP1CymkCEmZhhWKjgehGTCAHfJ2hTN9Bc7gAV4Pn/eawAwSb5/VUn2zR76kBgNEE7CJBckYdFHiAG3EWT7H2yq24FzqOgWpR9AKcCoJxFm+PhpyXYrespl1iij19BEa5JtWNPdFb8SYkdt9pW/5bsxUj5PXCZx7eEc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RVJKs95qRtGtS9VQA6UUVimPyrcfD2nxhHj2TVguLqoRxiE44JYbwTrjPimB?=
 =?us-ascii?Q?CGLYK+loSP+Gs0flGNxUm/Iz5sCH0VrVA60cr59pUiEP5YBAZyrw1WWSJrWQ?=
 =?us-ascii?Q?oGEPg39dlQDvFHmfO+RfAxehmTLNffxnt2qniXSp5daKfyOSG0ODCk9YEiZa?=
 =?us-ascii?Q?aBciskkOCbze+vVWoxMlrxaAxYvEC83R0GQeIpzjloMHMIw3QJYhY2b6hbz1?=
 =?us-ascii?Q?xZJLvGwYwInBBsDiXHmo9Q9fvKkXkiUcXWEG/WbbKwtTSWBFMpHbRTI7mNuW?=
 =?us-ascii?Q?8KmQtsLVxSd4/JbcMYTnunw4MEkZ/aclGMtjbnU4e/2JCpzeYekB/BZzNbCv?=
 =?us-ascii?Q?FM1yowP919z/XhkGw7+2FiC4ZciQnBKUf1n0CkWRqyFeM4meFJdiCh0SoACA?=
 =?us-ascii?Q?gckT3ISwecZdWdc5hJPZ7w1tvI8Z35yx7Go89i1Vo2z42BLhodGxWrZFheFK?=
 =?us-ascii?Q?eBSqYZMK0c0BMq6khRrdi5unR7tXR5GeRY9/4vSCoG1U5f6drMbKeM1MUpiQ?=
 =?us-ascii?Q?vl7mvNVq/LWV6faXLnFw4w6i7W6MjxASh6EjO7UaMBnsMKw5y68mITIpxNYz?=
 =?us-ascii?Q?YacPeKS0Uylm60eYQzhkEYh85TQ3uiJj8PtXOYloomU4zw1mUjp51garZ5n+?=
 =?us-ascii?Q?AC7gru9SFF9TGxMrvqpaVc/UGrGLCNjfL5GB33BPVrwElkE6wv3GiPMfEjaG?=
 =?us-ascii?Q?uxXEpZuCjL0GYeeK5whkXTFurPi5ubu2dopz33ZBUMn0kPLVIxNLoKjj0e28?=
 =?us-ascii?Q?lPiAm3UOXiRLuLHwUi3uZfxVUTDCN/IEMUnf0p46eaAqESkhGdpq1FmjzZ7N?=
 =?us-ascii?Q?fcVTNzj10FaiG6Ouy+hcfrmUlEzM8j4u8CpWm6GpeJNEkQzNEx0GqTBaaQua?=
 =?us-ascii?Q?1R5SKWAkRjVmBgA69UfuHsYI6ZCMnfACJD8BUxHc0dAJGC64N6Y2Vh35CRHb?=
 =?us-ascii?Q?rjP+3a5ILk6V4igqF+ybO/Abl4+2q8t5uicGU5k8l+oDWRl+v6j9eow3M3na?=
 =?us-ascii?Q?wwICMNVXafRgxVanm77iVCYRCa62XLXB9aRHETLjrp8nLK8elFNxLX7AhnFl?=
 =?us-ascii?Q?9UoQWzvoqtcWG/lFpF4OTRe7KfpdCWMJO334YKynDC6CoTrklMxn3bUqYO8x?=
 =?us-ascii?Q?kqEnoBWV9m6nz11g/LQb3PB1tKHysLqAaBqa5f8rHbhFgA8xycG7AUB6ECMo?=
 =?us-ascii?Q?MRR0vZLnGDOPwaNT2rbXEMacfNBM7kR4gpbydF9mS2KMZf/BKdqa7ffu6t4I?=
 =?us-ascii?Q?o44DcuX7SjYPHmwl9PGJrOXGGjVfJu9GFlk0JV7A+mXcDhpvjU7xSnO69RXJ?=
 =?us-ascii?Q?0/pEHCZcDYmwAgixedeKshoz0xg/TYrHwBwznkWpBOMNatnpghvYStXLTelE?=
 =?us-ascii?Q?gC78PUVSyBJJj9gS1u4yrG+ac1IUTlcdE72ounDAeF1A6wS/bjnYaVhTXZWm?=
 =?us-ascii?Q?Nk//ZEfOx0yQZt9U3RAGwAalADdfW1++TG58VtySFT/BUbjW7IWlAyXzAsjT?=
 =?us-ascii?Q?zzGb/GnK1cHtk4V3G5x2wB+o8IOGrqkPl9t0vFLDEiabz5bVIoO1Gnbjg7WQ?=
 =?us-ascii?Q?KOSej0h/O2iQJaJzHjderiV/Mho+VhYDGtAgu2HCKuYrxJph0oPE/HM60Z7X?=
 =?us-ascii?Q?y9S+OPKIY7kIR1vS+dASfq/kOEZUvHGmqswxMYQ88aeNTcMxsiYt7hQpYwXP?=
 =?us-ascii?Q?aVSyJDa0OBMCawC0SiPt/4ENUJZxjWEoUckyQ5DaKWdxjR1A18U149Xki1cw?=
 =?us-ascii?Q?usWm69y9nIs5KGJMOaJbY0NZE17YmuzfjAp7oeCuB5B1I1CnzWvE?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7bd1e35c-d18a-41f5-bfeb-08df604cf97b
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:43.1016
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mTQ3hHcMGs3xYIfZvWMokcdFbvy+eahl8Dp0xMrHFatihIifBXVWnLWK1slEUe5wMCDN1nz/uIHmZFQ/MjsVBCxd3Re98QWwe0Aajd92tNoOyXs2fJcYD1L4Q2N6y3CE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25476
Content-Type: text/plain; charset="utf-8"

commit 56c29fa3ee666197516a231e75aed789ae9c530d upstream.

The RZ/G3E CRU programs the line stride via the AMnIS register, whose
IS field encodes the value in units of 128 bytes. If bytesperline is
not a multiple of 128, the division truncates and the hardware uses a
wrong stride, causing horizontal banding.

Commit ace92ccef0c9 ("media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()")
replaced the open-coded aligned calculation with v4l2_fill_pixfmt(),
which sets no alignment, reintroducing the issue.

Round bytesperline up to RZG2L_CRU_STRIDE_ALIGN and recompute
sizeimage when info->has_stride is set. RZ/G2L has no AMnIS register
and keeps the values from v4l2_fill_pixfmt() unchanged.

Fixes: ace92ccef0c9 ("media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()")
Cc: stable@vger.kernel.org
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 35aab4f6f1d8..4063e90343a3 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -959,6 +959,11 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_de=
v *cru,
=20
 	v4l2_fill_pixfmt(pix, pix->pixelformat, pix->width, pix->height);
=20
+	if (info->has_stride) {
+		pix->bytesperline =3D ALIGN(pix->bytesperline, RZG2L_CRU_STRIDE_ALIGN);
+		pix->sizeimage =3D pix->bytesperline * pix->height;
+	}
+
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
 }
--=20
2.54.0

