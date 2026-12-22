Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.10])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.211.1797958784978770298
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=Dcgd4xdz;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.10, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TF8LQ90sWdOKsSn/XO16ixDDv3/EC+RcF93ZcSkWd620E9sZpgsAQtrpasCMt6PSbvj3Mx4H8UbrwOEcC0zyjqWb1S5ETKcUOTKX2ZZkeb+eNeJT/BFmZi54BU75qGthtM0qXcVgrzfscFejy5eR/duDiRh6RfA25UIHErazCe02O8YLHEahkhs6Ns6KwWDG1lGS7ficjWFL3NIb6N18nBM3f7uieqdnWDlRU+bonCPU77kJOz0j73XktOuijcdJiU/jzP2Fl2BVVdvhqJrpdI9U075RunKU37W4lz6U/ebRP9fZ5fWDnh6Lj3Jxerf/esnvT23Al8sirnuw73184A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U/KC1EUx4ZxVZAWTiY2PXjtN504PUH+VrNbqNDOhzFI=;
 b=w2sRW3qUSIpH70/4/ybvyCrpsZJe1adWcV1UmCA5uoh13Up4Wi9j2wVgJWbhHwHd0j6RCkreKIjrlAlRXGGczqPwrMiy5NwXFXWe9LaRl3ppOB6rLJ0h+C53B/H0aOPgJki7GfUs+7u0+Bm97WhcoXQMo3d19QEJqEbGsh5aaEU50jfnZDMwhANJBBjjukY6fzKruU4uvVYyv4Z7Ws4TJN/Z+xDU9lCidG0rW42O4dcZzMEIbVShJ3od4CCSNh33DyvRJbJrQ0QMqqkenTRIh8fuH4klAuf8WKCejIqowB1mOmM6HX9f9XiFKXDFxKnzb7QbGvOBYL3wT51b/UP5QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U/KC1EUx4ZxVZAWTiY2PXjtN504PUH+VrNbqNDOhzFI=;
 b=Dcgd4xdzXLEWYGVSR5zq8mNPMxMOKJDQZJf8zun23JiRnp0lhlJeBY9uP6/7o6TYravFQEfIaKN/2y9f6h+ffmuaW6oiPjEeuAaIRzjJ4Nd3Wp0RlWpSFpDGKcHXdSaYex1IYwfar7FoBZwlJAOmWfmUKUmsbrJJlkMvwD+E+iE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:40 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:40 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 2/8] media: v4l2-common: add v4l2_fill_pixfmt_mp_aligned helper
Date: Tue, 22 Dec 2026 17:58:59 +0100
Message-ID: <20261222165905.2453505-3-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
References: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0439.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::12) To TY7PR01MB045388.jpnprd01.prod.outlook.com
 (2603:1096:403:405::18)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSAPR01MB7398:EE_
X-MS-Office365-Filtering-Correlation-Id: b01839ba-d68d-43dd-0499-08df604cf791
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: aAE0mrdwHp5ml3tvMj1idD672rjTIbw9vQTLVuUhYqNCGlThl1BQPLpNzzFNhihl7exiajtkQyQ5iLYKDlsnSYZomGBcB5e0PBxzqhV8xUlb4cj0MFs0Hmd9vAtWsITn7Wyx4WGV+uwN06GamEVMkP3LFx/c79eRLj9RE8fcrfDVOoHdW0jz0rAzZRXgAWCcbmrq7yS88gdXZp4xjwD//1no63KXSbYcKZI7f410Dpy0WMQQx50sYb0ineKbMv/MEcWGQjetgLE7cAQ9mAS0T+naw6Vkr4FQK4tPloJC5JQQ5V96i5cyrCheOW6Urp7MZp8e7CeCdeXInNiFBa5TXrQ/DzWDD8bcvHaM3juqQbzZdsN5ylCimDKhgrjQulWqQsDD8PIxUyG+3LNtB1f/AHUsxpFqhHuhW8M2P485Cbn0y/RRXKbeHjDlHSPi/LDo8GQAgZegslcyt4Nrw7XjH2ayDPrrcwZKK41JzC5wrvlb3MnpModuBhRl647X0xHZaXhETuACb6dyWLX3kof8OTXHZDegQucZvlIVCJxehEEdGx3m9+d14zxadOZe406soUuGxVEc6C01uVkPEvqBCWD/A4KJ5tJ51GALjMUteTr/oLBoSkEnwpyDoi75DomAQ0tC9851DZMEs9YYyh5/qpjY5Zz4qbM7D0qpE5wW5wm3Zb9wchksOHorWUS1gKYXR80hGSCF4YJ+Q+dhEcg76FJlp2U09gnEpJiAHdFbWZU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EBvO0eAiVORffa/nVgdAPAFiSFvlDz1dHpncsHj0nASvoyYFZszwsEb9tA1J?=
 =?us-ascii?Q?uzjcDCKahqq1GPMqdVsAkjylytlja6T3SUy+upwPzOlz+lFo8xAzf7objUmt?=
 =?us-ascii?Q?lljMu1nRxOHaioU697ygDKJLUNXj91loun/07TJfU1j/gr5vC7xRLsSOy32L?=
 =?us-ascii?Q?MlZebXv1HYijkNoqK66yi7ZBo4vd4AVb/l5JwBGYd+igT5+dJu3DrnNHhBfj?=
 =?us-ascii?Q?c+aV67Qxn1Dc9Az8lghkfugREwAKAabW6Q2GlTRkU12FXXD4PAARsrHkVgE4?=
 =?us-ascii?Q?7AUCVtb8z1qUKmDUuPYY5UXR+sh+b1jXKDeFIkczHmHqrMJZccjUEsJTq0zp?=
 =?us-ascii?Q?aqkLlEaLnvCfLpsgvVuwPdx6sIU/RYr27eNFQaoWlhxCnJRprKHwtuB1JhYs?=
 =?us-ascii?Q?hNHjSn0Ez4HUHh6DcVmLrGdj13JnHFxDyAv9g+sLUgptGI3DytTLuClvFyD9?=
 =?us-ascii?Q?iQf8wDkiyREn5Nh/Df+Czyr/0ZXNQv0Skw6Sry9Kj1w+OEdRgQdQcoZ45ElL?=
 =?us-ascii?Q?6dHAnV8P4LSTIrebesAaW8bon3S7aLbGA2bazehor1YCKlrtjjQXySCBO9WG?=
 =?us-ascii?Q?LFvEDFOHk8C80fgXAOqYvF4J1dShUtYpR55pCrFLOOa5L20oJCCkDDWE51PK?=
 =?us-ascii?Q?GKU5ar7fr2NIwH2upZHitvAprL/7oNcnBoYOaRd7CSoodMvAEbv4RtheYKLx?=
 =?us-ascii?Q?sL3tcDyX4vpcEgeTt02dWuuM+Z+0X7LIou+x9LD/y707qtA53LklaFgsZ2OE?=
 =?us-ascii?Q?PJ55uk5xBdyBHO370GQEtpOjG+oItVXe7slloLRFcQT+HZB1FWSfE33H1IiA?=
 =?us-ascii?Q?VRCBX9qcUEOh3CHu0DupaliQf6ClWlO0Ciapc5S8lixdhVGHxoi6XK6EcNyH?=
 =?us-ascii?Q?vgNiK7X4/oOpyTmLtlZUOPYYU/FK4tvxTqRJma0DEEmHmoe+MUCsN590IxfG?=
 =?us-ascii?Q?9xjW7pAb/yrrvW4Cs+cPraj6B73hdMrD8XT32SdIUA84k6/jhrd8IS9eq6ng?=
 =?us-ascii?Q?4o7u+7IHhZn04zJ40bSB6wd8JyT5f26t36h9DAwJFavCLJolFi+vaLsODslg?=
 =?us-ascii?Q?VovIGLqdLvu6H4nX21Rdi3KsuZYrFg0tQzYhKQzsIxvbp+eNNhZlDSOvfUCm?=
 =?us-ascii?Q?KXRvSStn0SZuAy0O1OdX0JQO5rNuxYanEyg1yCFJ2OSLXktBIsS45/qEwNdi?=
 =?us-ascii?Q?X/lDIAu/Iz6NlewvWA3ssdexBWaGIoc/XBzsOYrOo9Iv0OKL80v7Z7Iv2y+3?=
 =?us-ascii?Q?P8+ZpZcQeQ6HJQDE0M96iOPFQVob29QP7+SeT4JU/Shx+BDdS9LD8ODeOpXh?=
 =?us-ascii?Q?/SQBmyaPX/PoxNAn0hOF0CBjYMh4p24H4nU88+CIwiPhIgU5M5YlQYkH2TKD?=
 =?us-ascii?Q?fhdPOsfVuIhxm+Pyq7ZgKKIevsUdDJuli6Je/q0man/3G34WQ+SryXGTO8gd?=
 =?us-ascii?Q?tUu4miWoWF+XyalF+20/MXl5qVKNz8xoSRjcvgEYpXL8wRJ3aBFjnCF0CL/h?=
 =?us-ascii?Q?UBfKsBSlQ4DsZT4d6ihttvB6D2a2MgXYF7SBST3oM9JRs7JkvAqAZvmL7Gs/?=
 =?us-ascii?Q?TXDRSM6XNwlO4xnCJxLcHECGjGmjNhxgDeSKGcR6wfapes3H9UKswZuRbeSG?=
 =?us-ascii?Q?ren++tF5hWbQKpAdSV3LEqEDKAcbTrt9tPlhLAEIPEv/bmuFhJ5M+8igH+Ff?=
 =?us-ascii?Q?oImnkH+0fq/ohulYvIhGvqOq4zmXgZxRouWzkU/VaZUnpolXH3eiopy0CtCG?=
 =?us-ascii?Q?6l8qnSlZHWJ9lVC0WydU49s6G3Z7IXQ5FwZiWITwLIx9U35caty2?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b01839ba-d68d-43dd-0499-08df604cf791
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:40.1099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ADHW2CFF0T3zYQY4eesa6evHAp2K5RMjYRR1snsYCOTJqg/ryqz9RcxihDtnoEfl75PMZiqYt49CaWVsc8Cn7d0UBBTESMayx2OxesOmWkj7AAY4WWeSFFvzHGMsN5uw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:48 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25475

From: Sven P=C3=BCschel <s.pueschel@pengutronix.de>

commit 2c225846271fc6b4f7e2a34271ebe828ed461772 upstream.

Add a v4l2_fill_pixfmt_mp_aligned helper which allows the user to
specify a custom stride alignment in bytes. This is necessary for
hardware like the Rockchip RGA3, which requires the stride value to be
aligned to a 16 bytes boundary.

The code makes some assumptions about the v4l2 format to simplify the
calculation. They currently hold for all known v4l2 formats.

v4l2_format_plane_stride uses an unsigned int as argument type to avoid
the later multiplication from overflowing the u8 value. All other places
use u8, as no practical use cases for a larger alignment are known at
the moment.

Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Signed-off-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 56 +++++++++++++++++++++------
 include/media/v4l2-common.h           |  4 ++
 2 files changed, 48 insertions(+), 12 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index 44115da9e428..9336e4d2a203 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -368,14 +368,33 @@ static inline unsigned int v4l2_format_block_height(c=
onst struct v4l2_format_inf
 }
=20
 static inline unsigned int v4l2_format_plane_stride(const struct v4l2_form=
at_info *info, int plane,
-						    unsigned int width)
+						    unsigned int width, unsigned int byte_alignment)
 {
 	unsigned int hdiv =3D plane ? info->hdiv : 1;
 	unsigned int aligned_width =3D
 		ALIGN(width, v4l2_format_block_width(info, plane));
=20
-	return DIV_ROUND_UP(aligned_width, hdiv) *
-	       info->bpp[plane] / info->bpp_div[plane];
+	/*
+	 * Formats with a single memory plane derive the stride of the
+	 * other planes from the y stride. To avoid hardware or software
+	 * deriving a different stride for the composite plane,
+	 * multiply the alignment accordingly.
+	 *
+	 * It assumes the following format properties:
+	 * - bpp_div[0] =3D=3D bpp_div[1]
+	 * - The multiplication factor doesn't differ between the non y planes
+	 * - The multiplication factor is a power of 2
+	 */
+	if (info->mem_planes =3D=3D 1 && info->comp_planes > 1) {
+		if (plane =3D=3D 0)
+			byte_alignment *=3D DIV_ROUND_UP(info->hdiv * info->bpp[0], info->bpp[1=
]);
+		else
+			byte_alignment *=3D DIV_ROUND_UP(info->bpp[1], info->hdiv * info->bpp[0=
]);
+	}
+
+	return ALIGN(DIV_ROUND_UP(aligned_width, hdiv) * info->bpp[plane] /
+			     info->bpp_div[plane],
+		     byte_alignment);
 }
=20
 static inline unsigned int v4l2_format_plane_height(const struct v4l2_form=
at_info *info, int plane,
@@ -389,9 +408,10 @@ static inline unsigned int v4l2_format_plane_height(co=
nst struct v4l2_format_inf
 }
=20
 static inline unsigned int v4l2_format_plane_size(const struct v4l2_format=
_info *info, int plane,
-						  unsigned int width, unsigned int height)
+						  unsigned int width, unsigned int height,
+						  u8 stride_alignment)
 {
-	return v4l2_format_plane_stride(info, plane, width) *
+	return v4l2_format_plane_stride(info, plane, width, stride_alignment) *
 	       v4l2_format_plane_height(info, plane, height);
 }
=20
@@ -412,8 +432,9 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *he=
ight,
 }
 EXPORT_SYMBOL_GPL(v4l2_apply_frmsize_constraints);
=20
-int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
-			u32 pixelformat, u32 width, u32 height)
+int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
+				u32 pixelformat, u32 width, u32 height,
+				u8 stride_alignment)
 {
 	const struct v4l2_format_info *info;
 	struct v4l2_plane_pix_format *plane;
@@ -430,23 +451,34 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane=
 *pixfmt,
=20
 	if (info->mem_planes =3D=3D 1) {
 		plane =3D &pixfmt->plane_fmt[0];
-		plane->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
+		plane->bytesperline =3D v4l2_format_plane_stride(info, 0, width,
+							       stride_alignment);
 		plane->sizeimage =3D 0;
=20
 		for (i =3D 0; i < info->comp_planes; i++)
 			plane->sizeimage +=3D
-				v4l2_format_plane_size(info, i, width, height);
+				v4l2_format_plane_size(info, i, width, height,
+						       stride_alignment);
 	} else {
 		for (i =3D 0; i < info->comp_planes; i++) {
 			plane =3D &pixfmt->plane_fmt[i];
 			plane->bytesperline =3D
-				v4l2_format_plane_stride(info, i, width);
+				v4l2_format_plane_stride(info, i, width,
+							 stride_alignment);
 			plane->sizeimage =3D plane->bytesperline *
 				v4l2_format_plane_height(info, i, height);
 		}
 	}
 	return 0;
 }
+EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp_aligned);
+
+int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt,
+			u32 pixelformat, u32 width, u32 height)
+{
+	return v4l2_fill_pixfmt_mp_aligned(pixfmt, pixelformat,
+					   width, height, 1);
+}
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt_mp);
=20
 int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u32 pixelformat,
@@ -466,12 +498,12 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, =
u32 pixelformat,
 	pixfmt->width =3D width;
 	pixfmt->height =3D height;
 	pixfmt->pixelformat =3D pixelformat;
-	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width);
+	pixfmt->bytesperline =3D v4l2_format_plane_stride(info, 0, width, 1);
 	pixfmt->sizeimage =3D 0;
=20
 	for (i =3D 0; i < info->comp_planes; i++)
 		pixfmt->sizeimage +=3D
-			v4l2_format_plane_size(info, i, width, height);
+			v4l2_format_plane_size(info, i, width, height, 1);
 	return 0;
 }
 EXPORT_SYMBOL_GPL(v4l2_fill_pixfmt);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index f600c963a862..b2827f1350b3 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -522,6 +522,10 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u=
32 pixelformat,
 		     u32 width, u32 height);
 int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *pixfmt, u32 pixelfo=
rmat,
 			u32 width, u32 height);
+/* @stride_alignment is a power of 2 value in bytes */
+int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
+				u32 pixelformat, u32 width, u32 height,
+				u8 stride_alignment);
=20
 /**
  * v4l2_get_link_freq - Get link rate from transmitter
--=20
2.54.0

