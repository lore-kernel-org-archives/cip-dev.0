Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.185.1797958712570943190
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=isu2bL7s;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.29, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DgiIXj9ZxmkwGzqyDD0TqLB7v0Q251KdGDGj6KaSfEU97eR6IK9E00e7q1a3Lj8NrW1Fh/kL7eomtn/cDk1KNXOetFynrobnYCv8tlNOS+yzWkjN9Z687iKAJze4jOaOqRjAL17GGNYkTCxk7IrCsdX8F6TO6VPE2mLjl+0J8q2Y+iO0ATeLSoZPKoNEjUTTHy6dT7Hr0bDomk75XeWXZpQaow/9ykngxMVg5yj+/jBQgHOxIH3M/hdePb6S9RzquCLHT/FogfC+fVF9ciBknDDSHhJMBT4y8E6+d5TxuQ/WddEa+E0lRx0A/9WmndivIkUHvQFP1Lie1+BrfU6qEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EKViAEkkLJRK+7z6BF52FvussRy/UxZ7tKo7LHrYa7w=;
 b=fcLeLvNPlrqWWcTW1cYgtopf3JH//xMzuW5Es8cWdXGcy1EerKX2GhCt7piqge/ACdIHN6WTkaWRXDgBJiGb1an57IaY9baZ3/ilaH0iDg7cUx0G8S+JuKlHUGNh3EicqLDQ5hjY8vRcyeYEInV2Q8QYxpwIcPa3+ehY4lsD9V4U/xlIFmpomIG6H6Bpj6JtRoQCB7PeRQ5c6ifEm54RA/4d7Iz2AyGDpQ6ubCZ6fpSsSgC4tAZMio+5ia4lUG77JclJt+tiFx4TEcx6SUWsviCIfOhvin4SaYUyKh5Yc7VUWhSuVoNrbW3ypf3RLyNtH6HRNRMi+D18izRsOOmfSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EKViAEkkLJRK+7z6BF52FvussRy/UxZ7tKo7LHrYa7w=;
 b=isu2bL7ssWjMXnNJCr0NVKMt2HpVB8LJlAAooU9T1BxY9bf++i1CrYUtSExMp0/KwT9HrDociOKHUflASicf7pcgHxe1p9T52a6HpnYCyHkG+E20XvM5q4egxClyFNNlXrCmaHPbjWyJm8XTfih6hisX4r+4WsBaqUG4JR55Di4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:27 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:27 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 10/10] media: rzg2l-cru: Replace has_stride with stride_align field
Date: Tue, 22 Dec 2026 17:57:30 +0100
Message-ID: <20261222165730.2453319-11-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8f8e606b-7def-49b2-ee3a-08df604ccc85
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: p47AGPVODBvKInglN7eAjKKooEFrRqKHn6A2AAnpkpekuoM8Yq6SnZ5eXjRBREOo0SAe4THv+PVku/rnWtIz0xvdbIlWqc5ZwSsN4JeqBMpXmnWRbNxLcCRYprfN0AwGDWS1oWFbBsW40eHkfia1fOH8PjfRWa3ngs5tXZqd1TnbPD2aqrPRBTDoVEVigwLUN8F/cdcq4jMTI2AHHg4JkTiz0Wryzx9BS8DqznzhmqHqNoI+5fJXTNy9UH3Iqi6Bdv8WbEXvV9i7a9HTAzNRwMflQhEYlbzaK08QSBX5GvaHnIK0bZBEi3SO415iB1KD8vFu1BQFvWrh1O1bfZznnwsBc8O2pxzHESnaDsRv2vdPgkRH2PKuD3jYJs1oFiiqop23zQVfTjWNByS2/gMYxVi03zC1WRSw/sXBaFeGKRZEGDxOZZewaUHZ6o4Sxh36vbWQybm2dG5K0RttRLKnxBVm42McZf67LfXu/Hb/V6oIvg2BjrAnaEy+8mNV5b7HPYX14Wb1tyI/+x0M/OapH/w7Th4jgMu2E6lqADE4DahN06IwDg+ghr1KA3oLNDRAnHIczxchvEIZCsTwBGcdJsbGun7uqneU53DgkrCFeNWW8WNSrN1wn3ZDkrNb0RpsmoisNMLDU2Hk21dqz73vg9K9mEP35nb5160POz5Fr/+5CVMRYyEPL1pEXYuob22+4sBhMq1/WZkwG3m0PnIz/826u7jXQtqKN3R9QndTxQM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HOjh2T7PLFHrAlTyiD71FUE/Uj2OhWOm7yoWd1Z1hjm3sJFPWWAv8Cy9roA0?=
 =?us-ascii?Q?6TdGXuN8jWkabwHbIDQMdphqDIDeNKctD/j6PqKidzGFHCtfcBWNntRCYVCD?=
 =?us-ascii?Q?eLG0dD4nt3qvI7LzvFeCH4E3fqWUFI9kioVPX0JuERs1QGIXEuFnYjYP115D?=
 =?us-ascii?Q?qCGl+QNilTxBhrb6Ezk/LomqQvf8cwIBP2wqwqwRxuRck+EOjcxdsdY1eFAC?=
 =?us-ascii?Q?QetWHDwVoksyG6fY7MsLzZoCa2pnfsyy5OA7E7Kahk37+fetqWUb5yn/usxv?=
 =?us-ascii?Q?Sy7NaDPeGDZohnx8M1NCJSDV6b6Ij28h7/5rQPPKInGujR7FNaZlXZTietiC?=
 =?us-ascii?Q?DkuctWmKMO3wUaI+idG2rT0W2sAJgHhnxoiVvI5Qr4jLC7c2nPe6KibX+Rqz?=
 =?us-ascii?Q?zDUjFVlih5YDziQRp0BhzQTueIW1qq3ZguC8kvsPjidEqOrljq0oY4ecISdR?=
 =?us-ascii?Q?1Lh/6s5NIZZ2vKUVW7xi9YC8r0fAvrnOdr38dkwylj/E2SIU8UxLc8UWiPlr?=
 =?us-ascii?Q?O4uyP/PxnIP6SpbXNcV8nLuXcVDkPm0QRaGaMYFUm97YCbWxRnNrIQCouHJD?=
 =?us-ascii?Q?59QdKcEJpGbnQtNqinsQJYd/7RH9/e2Nj7fHqLNtM2pD9kAdQ/n6SyYRopqf?=
 =?us-ascii?Q?1KIJ4VoD42/A4C5lbzwFCjHxErzbvMH/KwNIe/1Zhky0cwF3A3p8Fv/nWd/P?=
 =?us-ascii?Q?wtDbkY3GWUC40zH6dXqjhlw6pCrKxHqJ1OtLyl2Oh7OAmDE0hRliA+CZkJeU?=
 =?us-ascii?Q?D2OHNbBPz2KBoSEqsHMVcnl2AeUE4eRHNh7zp8HzLty5J7z3y0M85Gv4zA6a?=
 =?us-ascii?Q?9Dini1dluugHhfy/ees+jgVC6VCLNbGPcJBWIt2gePXq6zHqZSagcVbt8Ixe?=
 =?us-ascii?Q?WO91mxfZ+viq6kTdtE3oBBxX6L3xuZPhtqQYNybvqVUsRSzLFBXb+9kLO/d8?=
 =?us-ascii?Q?WdZs0seltGw31+Kc+pBBuaoUnJTtLTAgvJyTLsugpXfkckps7x7YVIsCaW/s?=
 =?us-ascii?Q?hQ76wEHP2+/AOaEXormbJuIQUbuhAAbILrTpQP3WOnj5OQ9JFaPb7QtMeXNA?=
 =?us-ascii?Q?n+TJBV2XNmQTR2Pvs5vB6qTTy7lI9Lspj2/xo161a2D8z+dTWKNduTu+zwYx?=
 =?us-ascii?Q?uNGruGxYswrXiEhefx/VRg14IfRkVdWew7gcrt3v9vUcs6+gVgR/1HAGw0Xn?=
 =?us-ascii?Q?Su1YoxRyOPvt5YU11P+kxgiMh9Ea5zxrs0Nv2nCQ37jwPG1REHMbQ5rlyyZc?=
 =?us-ascii?Q?jGo/1sEg9QLP4dqgLupD9q07WEvXqFbEb+TnGjBOhICL3R7NzHnE3YPXZyNQ?=
 =?us-ascii?Q?INBUbFd9hXmlemeLp2XYGVk/ruM5RuH3a35UaBo5Sq4Ja2HhLSs7SIUEPWV0?=
 =?us-ascii?Q?Dd6EHXetqT28Juz2X9Vbhok5g2z0ZkDGbkrVeKj+vMUMdH1s72PSbkbMlf5b?=
 =?us-ascii?Q?qSJrJlkr827W90nny+Ee/HjJh17UlT2NbRqkuiuuTi4TGNTGzHpPNHSBEfHj?=
 =?us-ascii?Q?qNKZbx/Qvye7qgXi2eWQejmKLQvPhxVvGGSoeD5lkpUu8Ln9Lb6Laa+xRz3d?=
 =?us-ascii?Q?ybzagHUJLBIJuFh+J82uigbFcIxqAU4h6mxM5PlpO3GmT4WidirEZPCfyRrf?=
 =?us-ascii?Q?YzRFt8rUBDdhsGVnZAN+qKND/3m9PLzvl9/psIZIporygbY6F/3ZPScySllY?=
 =?us-ascii?Q?pC3+8X/q7HMqv5y1hCJsc0/G5SwF0agZPyrRJK38PRBTcQAk9dZ9V4NDusc8?=
 =?us-ascii?Q?D80oGqu5/PC2HdPT7gBk03zQtJEOinOqn3WeTsEmobMeYFX0tCCV?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f8e606b-7def-49b2-ee3a-08df604ccc85
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:27.5740
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IcP5cihJuJZGf4ICH0v7tTAKz3MioJGp/3xZrN288dZ9mFd62aIArA6/pHD9WJ22sPI2t+KO9V/fW7jty4VzFgQ6UNf0BK+OX/1JRMhwlzRMqv0G3lJ+pWN4vlo4d+mH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:38 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25472
Content-Type: text/plain; charset="utf-8"

commit 3542921bd11eb4e8f3efc68991bcbeff337cb8c7 upstream.

RZG2L_CRU_STRIDE_ALIGN hardcodes an alignment only RZ/G3E and RZ/V2H
need, as only they have an AMnIS register.

Store the alignment into rzg2l_cru_info instead: 128 on RZ/G3E, 1 on
RZ/G2L, and update the code accordingly.

No functional change intended.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c  | 3 ++-
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h   | 2 +-
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 7 +++----
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c b/driver=
s/media/platform/renesas/rzg2l-cru/rzg2l-core.c
index 0274873c5fe9..3e7c57ecaff2 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-core.c
@@ -364,7 +364,7 @@ static const struct rzg2l_cru_info rzg3e_cru_info =3D {
 	.max_width =3D 4095,
 	.max_height =3D 4095,
 	.image_conv =3D ICnIPMC_C0,
-	.has_stride =3D true,
+	.stride_align =3D 128,
 	.regs =3D rzg3e_cru_regs,
 	.irq_handler =3D rzg3e_cru_irq,
 	.enable_interrupts =3D rzg3e_cru_enable_interrupts,
@@ -410,6 +410,7 @@ static const struct rzg2l_cru_info rzg2l_cru_info =3D {
 	.max_width =3D 2800,
 	.max_height =3D 4095,
 	.image_conv =3D ICnMC,
+	.stride_align =3D 1,
 	.regs =3D rzg2l_cru_regs,
 	.irq_handler =3D rzg2l_cru_irq,
 	.enable_interrupts =3D rzg2l_cru_enable_interrupts,
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h b/drivers=
/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
index 226ec6f62f0d..2216b7e8cd68 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
@@ -83,7 +83,7 @@ struct rzg2l_cru_info {
 	unsigned int max_height;
 	u16 image_conv;
 	const u16 *regs;
-	bool has_stride;
+	u8 stride_align;
 	irqreturn_t (*irq_handler)(int irq, void *data);
 	void (*enable_interrupts)(struct rzg2l_cru_dev *cru);
 	void (*disable_interrupts)(struct rzg2l_cru_dev *cru);
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index c278e4f300e3..55bfd298b7c8 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -32,7 +32,6 @@
 #define RZG2L_CRU_DEFAULT_COLORSPACE	V4L2_COLORSPACE_SRGB
=20
 #define RZG2L_CRU_STRIDE_MAX		32640
-#define RZG2L_CRU_STRIDE_ALIGN		128
=20
 struct rzg2l_cru_buffer {
 	struct vb2_v4l2_buffer vb;
@@ -242,11 +241,11 @@ static void rzg2l_cru_initialize_axi(struct rzg2l_cru=
_dev *cru)
 	for (slot =3D 0; slot < cru->num_buf; slot++)
 		rzg2l_cru_fill_hw_slot(cru, slot);
=20
-	if (info->has_stride) {
+	if (info->stride_align > 1) {
 		u32 stride =3D cru->format.bytesperline;
 		u32 amnis;
=20
-		stride /=3D RZG2L_CRU_STRIDE_ALIGN;
+		stride /=3D info->stride_align;
 		amnis =3D rzg2l_cru_read(cru, AMnIS) & ~AMnIS_IS_MASK;
 		rzg2l_cru_write(cru, AMnIS, amnis | AMnIS_IS(stride));
 	}
@@ -942,7 +941,7 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_dev=
 *cru,
 			      &pix->height, 240, info->max_height, 2, 0);
=20
 	v4l2_fill_pixfmt_aligned(pix, pix->pixelformat, pix->width, pix->height,
-				 info->has_stride ? RZG2L_CRU_STRIDE_ALIGN : 1);
+				 info->stride_align);
=20
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
--=20
2.54.0

