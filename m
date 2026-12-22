Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.160.1797958690810124153
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=BHahhyNb;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.19, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TQunvi2MzLX8yto+4QKI3m72WxfLDq1C7FaFFALPstRNzeB7HG+z9TlzwI373J6JO4poqt1BOY1o7j+zxzxHQ8Izo3TzeQsJaOPguwNEuuDkjkJ0aMPuRPqn0wGy3CdYqhnH/U5mDwRev36PKZFqKoTkxasKlCETP0Djw/THl8kqfUlZ3inusH6/ECaVS3N3LjBFqfUgsGU86CJoezOf/yrk3b56YU2XICzbH0Bi9pmfwvtmytAEYS5jQYunqy5AVy4jcIAnGeDRjWMH34DMe8f5JliB51azalgYMbYJxt85/PURJnn/Go9B5rv2ihMGZS/3/WPQCDJ02K0EkMANhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vT5bKT5rXWm9hZbnyvrAT4ETMS+9Ut0rCdiOzssJ3YY=;
 b=JKEwARsc5WI4OB1WjgusDdXz0uZbs+GDfrKfNyCMy3e7aQNtMoXAgKN4wZasYEqgEJuRN2TRa7FcabnJCYx90cUBA3CdIpnU9xetsjoRI37k4OpTBRXyw/cUn4ePr3MmNaEPp5D4TlJSDzfpVmtg/exEjdXRJwfSKv9+pbBfjak4h5bgOGfwkrckRiEEsETQyygNBvyuaDj/YcIorJxPbW8SqwP0j057EFuzi7ULqQeAhunR7HYWAyAvx2ptntnlUR2XchpInvKLVo/DLKzY/kLXYSveYAb+zx7HF/V8VYNliCeWKB/7E3XCPF98dX6iKEAK88a+XKXp/fOWq/jtlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vT5bKT5rXWm9hZbnyvrAT4ETMS+9Ut0rCdiOzssJ3YY=;
 b=BHahhyNbhicE74iVOSTx7yOxfBzMOo0kZT73aAOoObMBdayDQePgi8BEsk2zxOWyzgKt6uUD3z23Incub6iFs0Z3znXieri4EcjNgO6fed0QKl3J9a2jpsffTC1JY4Yu5FTZ/B1wNqgFzwRDAU9+/4JhETCX+Ly8AaXZxJTlRak=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:09 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:09 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 04/10] media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()
Date: Tue, 22 Dec 2026 17:57:24 +0100
Message-ID: <20261222165730.2453319-5-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: afe5570a-abb2-4cbb-9104-08df604cc1cf
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: z1bPDCr0VwSc0daYP1OYrsV5+JNatFn/A2jI0zDeO6BjlKN7F1ixBE8yAFL41BJ61XnR5byD0CYa1XmxBwOvZp1qSJjxz+yRd0tiYxt1xob+0KKZNzaRemTbnae0hX80avgKkfD/WADOFRkKsDl/1T3GXpFG8u5M6+d89Pag11SbU/q0qwLYbirQ116sxoHrxw4OlFibYuJg6bO2iuH6Nf0DzVOVJMG3T6U1N04dakV/8P+GGutK79SDYNtc4bYm/vJersmWOiAU1jM4BT0oleVJ/vCnscxWxfYf6Djx78+u0zAmK91AZ8IoBqNXPDHbrb2u36fpQp7DgVpOA+R5fiXysNeaAELDowdH5EHtiZrnm98DhjYyldmyE2EnCP1qo9c07h6TXskRd9jZi02lOEvT0n+lrt5u173fZdssWEjzx6IwlOPvql8KHtYf2anpCsSUtPBhAD3v6BhxkVyE9vDYM+x+N3iw4JP8GkfFPWSnCMvNkVwMxzn0tbFmYRenYkqfGMiNcFT1gbx0UTsZR34ld/G464a79ypPYF4fuZD4wft6SObjX7av1+z8BouYj3LBb8wR4eqosePr1dwB5kh8e/LdsuVOaTdvAcbuGMMJ0nnedyOktEk7ILhlSbjwUEnQl5MKVfxPu/w9lYOflz2Kx2RDiLqddunyVTAg2s0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?M0NbhzVWOPC4fkooQTQ/G6bt4hMDE1lPCjYdZmX5hz5z3tJvbiQ7Gpg8z2It?=
 =?us-ascii?Q?XfSmOx9X8fGFCAfzHPEdrbGf4cFi+Ehf0JSBYEKNGEiYQwhHQCcA/m9+Yp6X?=
 =?us-ascii?Q?CiQLK/V6Lz9bKUp+E2lyQbYRAxzAikzGs4eb9JKStzDoIzqy7Aj9GXq+MQui?=
 =?us-ascii?Q?Ex/NNiBkOqcbh9xIBcFdQNhau2UV9Jj/txEDYEdtj4fDF7A+pPyi5Rhw36Hh?=
 =?us-ascii?Q?tSgQkw6XN3SZvtdBHHJxrzShybTsHAiFIAEKQGxZL4tKOIsDzFiIs0Vjh+5p?=
 =?us-ascii?Q?wXg8dJ6AXSZmCDw3lhXlTYG9KWavPkNzcRYI9lhZFsmGWWerG78dFAvrIipk?=
 =?us-ascii?Q?/hGaEyd/PBKDh9yS3ONODIC3j47SGEIalUnqANkpm1jNwwrNj7cxfSuWk2qU?=
 =?us-ascii?Q?BivY5kNk02FIjMhbVf3Z8BfQX/QbX/bBWezXDsOd+C/gwoNP7/JYYI4CYc7x?=
 =?us-ascii?Q?dBU/jek9eyUN0+vJalqkKhtqIBzTGtqVGmgvKDBnZzbPUEDLNUZy20+1nFTA?=
 =?us-ascii?Q?Ldav7IZAwNQfcHmCaxqZtmPEcSrBRqz6oTq2E0wuoj1IuxEk7cWsNF0eyofZ?=
 =?us-ascii?Q?b+MSWgyDtRdclLhN3YyHWQVPvnBczt6B2xO60H/823zsNoKmHq+NuZfro+/G?=
 =?us-ascii?Q?/PPd6fK2TmsFoqnOUA4NgvjbqVLZH8Kw/VG0Mr5gVVwax8fEMCm5/D1mk9Dg?=
 =?us-ascii?Q?IEnvB7xuJKl27xto9iYmmIL2nADM5sX2p44pNRr7ZSRWH67eT29mjxPLu5aB?=
 =?us-ascii?Q?FDLGvo3quu7m5Mu7kwlRoGY6qZIPpYwGUuZy3HlPhlUZ+shiX9dikqcjdH/Y?=
 =?us-ascii?Q?U6sFbCjO0Rtqp6RVUko+H1NUDbnMc2M+5JH/Lx8ZiiAE3jITyb2clsoFjanM?=
 =?us-ascii?Q?qM4zQVxKpYpSjkPHXphuE/HdiC0fGxgRq+QpBi+YBLMtxFHa0BGMuVFT3Lyf?=
 =?us-ascii?Q?Thfbuu0nSlILmpdiqEf627nDZqYnr79xk4dKLxVRyvXt8VmNYZhTjLS4r1Lo?=
 =?us-ascii?Q?JQZ768fOwrzufFin28jbkaDjdmZzWffaZcCinhkoN/v8k9jYWayhOfCPRznc?=
 =?us-ascii?Q?Z559QmQGH9n0iNB6zg8GBRGMgq7R/QqEY6au1lw3Vz8WT5lbpcc4bajR4c/f?=
 =?us-ascii?Q?dkHW9h/GSOpdMzyos6reXwfhN8ThOHhrkpkUmdQCXs5P6/bx+fSGmnrAGvz5?=
 =?us-ascii?Q?cgxW2XkeLL7ZEvncZVVB4wcEBgLuA+iePtSVNgXWPuyJfCXxfJdRZhIGBoZ+?=
 =?us-ascii?Q?8FFE7NzKl0mhGBZnob9Xy2RwP4+WvWm6oXBLlxXdeUGc2c28PAbEcZEQ6DnS?=
 =?us-ascii?Q?fcRojdZ3c3Kn3GLE7egarVQB4cpWCk+XtzaEwLSXYuT6Zl038S0SyRHZ7+wu?=
 =?us-ascii?Q?OlQQ3DU7R/mBGTSEM1+NRihmU3rJNdQbguqV3U2CBhkpxeBkVEcF+dfv3mNE?=
 =?us-ascii?Q?tXHeI8bu71US3iyjP1LKEPn2qKi1945jK8WUnkAfVgSwDKLMto3f55TBAAGk?=
 =?us-ascii?Q?UG5Xi6eB4lffQljo/I1HStwiW1eiuKpjj5z1+EnEpanwLkgfuhFLQk0uhv3c?=
 =?us-ascii?Q?mdIif6CQ/rTINvLOD8E9ouR1dYeyyI/hsVpsdru/cvPo3GzRbWHN1WjCqqo1?=
 =?us-ascii?Q?OooaAh3GhC0JMq6DmlN/Te104vBAC8cDd4NytRCKMRTxiulrP6IpLkSHAvpz?=
 =?us-ascii?Q?i6MhSsAK9Lm4160FLQRR1smb1Jvi0suMsC6nR87ZLy9Ie39w1xfv1SRAGb1V?=
 =?us-ascii?Q?Bjz3u2SfXzJZXRVg/g4+liHn1D4nQx8jZ/MUqf3lXQTMPpm3hnbD?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afe5570a-abb2-4cbb-9104-08df604cc1cf
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:09.8110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WXdsT52a8+lY61wQYvfnxNb0FU9hZCJi7fjs3FmCg5MjvZk+i/eR9Rk8xLh6JM1ajCh1rmfbsUSOEJAUyRnf16lFj6kG/Nc+oy0RMNsp4ARqYCBj5E6/YdviEOi/zZjf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25466
Content-Type: text/plain; charset="utf-8"

From: Daniel Scally <dan.scally+renesas@ideasonboard.com>

commit ace92ccef0c9bee4fad192b151c1aed9eef7f7c9 upstream.

Rather than open-code a calculation of the format's bytesperline
and sizeimage, use the v4l2_fill_pixfmt() helper. This makes it
easier to support the CRU packed pixel formats without over
complicating the driver.

This change makes the .bpp member of struct rzg2l_cru_ip_format
superfluous - remove them.

Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Daniel Scally <dan.scally+renesas@ideasonboard.com>
Link: https://lore.kernel.org/r/20250625-rzg2l-cru-v6-4-a9099ed26c14@ideaso=
nboard.com
Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Hans Verkuil <hverkuil@xs4all.nl>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h   |  2 --
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-ip.c    |  5 -----
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c | 10 +---------
 3 files changed, 1 insertion(+), 16 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h b/drivers=
/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
index cd14ac40408c..226ec6f62f0d 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-cru.h
@@ -68,7 +68,6 @@ struct rzg2l_cru_ip {
  * @datatype: MIPI CSI2 data type
  * @format: 4CC format identifier (V4L2_PIX_FMT_*)
  * @icndmr: ICnDMR register value
- * @bpp: bytes per pixel
  * @yuv: Flag to indicate whether the format is YUV-based.
  */
 struct rzg2l_cru_ip_format {
@@ -76,7 +75,6 @@ struct rzg2l_cru_ip_format {
 	u32 datatype;
 	u32 format;
 	u32 icndmr;
-	u8 bpp;
 	bool yuv;
 };
=20
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-ip.c b/drivers/=
media/platform/renesas/rzg2l-cru/rzg2l-ip.c
index 0bbe31245df0..2e87ff4373cb 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-ip.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-ip.c
@@ -16,7 +16,6 @@ static const struct rzg2l_cru_ip_format rzg2l_cru_ip_form=
ats[] =3D {
 		.code =3D MEDIA_BUS_FMT_UYVY8_1X16,
 		.datatype =3D MIPI_CSI2_DT_YUV422_8B,
 		.format =3D V4L2_PIX_FMT_UYVY,
-		.bpp =3D 2,
 		.icndmr =3D ICnDMR_YCMODE_UYVY,
 		.yuv =3D true,
 	},
@@ -24,7 +23,6 @@ static const struct rzg2l_cru_ip_format rzg2l_cru_ip_form=
ats[] =3D {
 		.code =3D MEDIA_BUS_FMT_SBGGR8_1X8,
 		.format =3D V4L2_PIX_FMT_SBGGR8,
 		.datatype =3D MIPI_CSI2_DT_RAW8,
-		.bpp =3D 1,
 		.icndmr =3D 0,
 		.yuv =3D false,
 	},
@@ -32,7 +30,6 @@ static const struct rzg2l_cru_ip_format rzg2l_cru_ip_form=
ats[] =3D {
 		.code =3D MEDIA_BUS_FMT_SGBRG8_1X8,
 		.format =3D V4L2_PIX_FMT_SGBRG8,
 		.datatype =3D MIPI_CSI2_DT_RAW8,
-		.bpp =3D 1,
 		.icndmr =3D 0,
 		.yuv =3D false,
 	},
@@ -40,7 +37,6 @@ static const struct rzg2l_cru_ip_format rzg2l_cru_ip_form=
ats[] =3D {
 		.code =3D MEDIA_BUS_FMT_SGRBG8_1X8,
 		.format =3D V4L2_PIX_FMT_SGRBG8,
 		.datatype =3D MIPI_CSI2_DT_RAW8,
-		.bpp =3D 1,
 		.icndmr =3D 0,
 		.yuv =3D false,
 	},
@@ -48,7 +44,6 @@ static const struct rzg2l_cru_ip_format rzg2l_cru_ip_form=
ats[] =3D {
 		.code =3D MEDIA_BUS_FMT_SRGGB8_1X8,
 		.format =3D V4L2_PIX_FMT_SRGGB8,
 		.datatype =3D MIPI_CSI2_DT_RAW8,
-		.bpp =3D 1,
 		.icndmr =3D 0,
 		.yuv =3D false,
 	},
diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c b/drive=
rs/media/platform/renesas/rzg2l-cru/rzg2l-video.c
index 3906a53c1acc..058f90782f48 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-video.c
@@ -941,15 +941,7 @@ static void rzg2l_cru_format_align(struct rzg2l_cru_de=
v *cru,
 	v4l_bound_align_image(&pix->width, 320, info->max_width, 1,
 			      &pix->height, 240, info->max_height, 2, 0);
=20
-	if (info->has_stride) {
-		u32 stride =3D clamp(pix->bytesperline, pix->width * fmt->bpp,
-				   RZG2L_CRU_STRIDE_MAX);
-		pix->bytesperline =3D round_up(stride, RZG2L_CRU_STRIDE_ALIGN);
-	} else {
-		pix->bytesperline =3D pix->width * fmt->bpp;
-	}
-
-	pix->sizeimage =3D pix->bytesperline * pix->height;
+	v4l2_fill_pixfmt(pix, pix->pixelformat, pix->width, pix->height);
=20
 	dev_dbg(cru->dev, "Format %ux%u bpl: %u size: %u\n",
 		pix->width, pix->height, pix->bytesperline, pix->sizeimage);
--=20
2.54.0

