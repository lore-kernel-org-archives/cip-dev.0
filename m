Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.157.1797958682147404847
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:03 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=Rj13ErWP;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.56, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L4+YqhgBKj5wvh3Huoyid4R1dy85gj7n8qDGSdb7wkB1RLN19pOsNvOtAdtQ8F0H+56NZewp05q7kvf104XqGxqWS/lDppJa0nExkL9oBf/g1jhYobZeBNiYuH9MXZcZWOmDuYBDv1UgD3FNc0ML6aFxAvFuvYY9CYdQjOeE1Q5u+gLvGFZGYj6c1AaSeBR6RFzxxVJWI76v/V57vRxJU3O0SvprhT16/OJGoGUnyViMRC6bMeOAybXMxEAJsVJhM0sRWnU+nlpXR/glUJRykU1u0GJHWZle1QtPhr4TwZJEettoLG3ZhttTxLozN/67DoO+vlX7LyGfwVXcNRzWpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E1OhOZkce+SEjvtJgeIuHV88czxeW1gAej3Z4Me/CV8=;
 b=zHmbCvPSdKEDBF0k8KuiuRxU21VwV8gnkYadzsJh458iKpG9TRESUBmoQZlDrCbJnkGGqNo3y7ftLJKObL0niezVARR/jwJnos2P6LwlNOYgdXA8bsdVLLdYMGZZqJMu/7T/AVAE+zoEK7mQJC8MgiVtWHvbAcmsX/0gFvCwkyyG5IPf7yng/6odFsC3InjOsUm5QB0ipJmV757xWPLIOLgXn7KOwc+Ji1lboGrtSNod0UNRDXBF8eEeMavxSKawtwf33J2ahpAsPZwgAa/V9cR/Ky5j8pQvzOtVTII2FNpgzg/eWiMDkjvTV7lp3Dt2AhTNJo/VT52c/mMuq4Q4BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E1OhOZkce+SEjvtJgeIuHV88czxeW1gAej3Z4Me/CV8=;
 b=Rj13ErWPoz3JR8X1zfrxMSHIwtd8dfo0eC/3efAs89+DaM4TSimQk23LtfS/1eIGkwuHRZXyTwrnwV4EELLQBMCyR9NYNudIeaZF+YVgrmgGIAle9pKxvU9o3UWQAbEDABmMHLeScbPfdePuWGxLGgrYzSLJ6QHhgjZPSawEuX8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:58:00 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:58:00 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 01/10] media: v4l2-common: Add support for fractional bpp
Date: Tue, 22 Dec 2026 17:57:21 +0100
Message-ID: <20261222165730.2453319-2-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 707c98e2-0cd2-4f06-6a95-08df604cbc7f
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|22082099003|18002099003|38350700014|10067099003|261026140227099003|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261028144727099003|261021135927099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: GgIFkgWu+Sf0shdqw2LTtLVLNj2oVy7RPiapzO8s4HNfXS6Av4RtJCXChwQ2U4RcLVlKOeIc4EynVzE4RJpvOAWQBsTtDE91666LhhpbTR1UkB74XO9MI+xoGJXrDg3hi3en6EkkR7wXCOWRv5znEAQxUPfSHhzV5OV9d9VKWMK2zlHvvnWSbL0BRyQzLBMXxAeidRtL9HuZMEjy81X/u6HZ33qUp6mevoziT8+HwIfBU8nTFYcFGB0sGDHBhA1bT7IOVN6kC8E4RrgH06QNQY3y33RVLNgulrdSxOVJgjhnJQkAODPZva68ADy5XA9mgPhZsfLqt084a/QMvdnO6ypCRl3FWEm12CGYk+/YhCLI1AXuev7/RNVMpq1RHOx5hOtJPnryg9d0EcVl149GQpFQNA7t0uoXbWI+EkUroazy8f9B5C/f9tckyxPeKyZAwezjmGWfTPoQWpYQHr8GQ0rwdTvkXie7jyoGTcnRynXOKQm8nrwBvaM3Vr2RS+uR97U1W2qd84TCJpzsZ3/pKfslTIfkjPq+xxtdBrmfFMMpBac16SxfFARfXzKF+RVYMpGai7X5FEbbVsSYsOoStS8FiOE0e/TJ6z6NrpLT4oxA+ZoAtSXDGnboyam2v0mYmOv6HsSsItZ+PYX3w0bb6V6dlWf4gU73Jn448Tj73SCSs+l+AH4JE9z6qtxK8l2pV4+A3GNs5qLsQtmfBYI8CJf1icr2RgEcxuw7r7PsDXM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:es;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(22082099003)(18002099003)(38350700014)(10067099003)(261026140227099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261021135927099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S6KnaU2KINxL2L5G7Y9dR9uDREiY0Fjee7ZXQ97QMjRnYOQzP5sKevP+UqCQ?=
 =?us-ascii?Q?hb6UtGT6eDRCLuUC3eLAkq8QwWkmkMe9oOHIuUddr5LTW92v51EBok4Kq5A4?=
 =?us-ascii?Q?JLkafjjjZ6he1ASfZJvVlnbwkm4EZ6vTUNJKeJNeO6eb0cAwAkAUbD9MSf9Z?=
 =?us-ascii?Q?dLTWt0NiDS5xta6BBxQgQ9GmGxnf7VpJltyep+1mvlGQ/Pa5YVdfQYZdxCS6?=
 =?us-ascii?Q?dNtJYIyEvF9qym7tBgihSp3VQXRTgo1u1rMCcLE4WEd9lxW83HE6GLu9riDJ?=
 =?us-ascii?Q?xfWw6hIvOX1z2ZhwEknzwec1FFwApFx9FLAnpN9AvhneLFfP0qXOD+DCXeSx?=
 =?us-ascii?Q?2T6VjyLFgCuoiWDGBJw3MnHHYEtjgP3xXXh/9+20GbIgBj4ToLjMpSr0Gurj?=
 =?us-ascii?Q?LpNebxXlsaHwRgRQssdewdJ1yECYn4T7ju6RoZxyYRQ0sL4Jhz/OeSdIo4bA?=
 =?us-ascii?Q?bv0oc88OdVqfTXNG6MyCxuT1TH5kQx9NN3gUhmXEF8Gq89R5LCCdYObQ9I7v?=
 =?us-ascii?Q?u3KBhbXriQaJIOBuJWcx8UqIYX5HXTSt14HFpK2XfMhEyCkHlGAZPsfbr/3I?=
 =?us-ascii?Q?Ehckpo/Dw6sY9WEwRg6brVHU/C+SRAEieSlpH6LtKNRWjT/15UAUMbtKt13+?=
 =?us-ascii?Q?gz02F/tO8+O63bdVh/xJXCXu49z0xqB41ngdbfa4cyIEknbVLxJtiwGzikNK?=
 =?us-ascii?Q?CrO0zbC443NRNhoDsDAgHGFfNPQUpLR4wgdCW05JJo79lbHfIRq55FmaV7ts?=
 =?us-ascii?Q?yxwkA55N4kBCv3+sxMzG9RCwEuZkIsyJkp+019sPs66x2YA/u8WyYJp3xYmJ?=
 =?us-ascii?Q?1RQuW57/IAX85d13TkCeWGUmIYkG9k8tS7meY/9uXJvu07Ihz9bF3YBuJuT+?=
 =?us-ascii?Q?QIlq2gQRFwDWbrPBnKUO/sSkZa5bL5/UoLMHbKbSqzPu2WQaiquQz1xqADSR?=
 =?us-ascii?Q?o9x6Tufh3ObvtOAtoV3nKde2F58pQ3qsHVS0xMbt1C5de8crbXgTR3MczYaC?=
 =?us-ascii?Q?ugurXD5gkdEQXIrfX2n8+9ueKHFNHkuFVAENjwWLlKlu2kkI1uH0B4YQdqyX?=
 =?us-ascii?Q?4BlcS8PoP6LSx0yQnKM0UyAdU7LGQ5Ts3xcX1dqJjZGUQhds2atIXYjRa531?=
 =?us-ascii?Q?QJr8ls6qMt5wxH+TiXXNPgidLSKZzdcIKa+qDqDHvrL8lvyg1RYTkqBFRlPJ?=
 =?us-ascii?Q?3Q7BQn6OiNzTzB0Qt0BvVrEI0tSm+ap815CWxlIr46aAhD4PGfM+xULUQkId?=
 =?us-ascii?Q?v0SXO5QHA/kN48zGmDFWa5OkoD2YU5mMDyRJpWe3GpDIcIeokMRRWW3sh04+?=
 =?us-ascii?Q?L8+ITcZPLSZX/kTDIYnDcTRrsk2Rdm5+Gx8JuBkovhHfFThDoJFHnITqYq/D?=
 =?us-ascii?Q?qyqQJSTUqvZROIgMsBLycvx1UzKO5uKX5JO+xBzPMGSo1ujhoF1gAzoivhsL?=
 =?us-ascii?Q?xkDJxFeMgqN7L4RHr8wcAfTMNpYju9BRIxBpW/SB6oUFlOghZkIJqj5QgBco?=
 =?us-ascii?Q?HghZEb6mRq2xW7DkTONLmPwoV7z6UIYBnu9NUfp8q592o7uiyw6//YjfXhHh?=
 =?us-ascii?Q?rTE1BN1NhCKuYDoyZlnDBXhvQVJUPPwoEJsETGzMWHQO+uuwk4Czpv9eyur7?=
 =?us-ascii?Q?ktXSO15nw32lrg6gCu6vwJClD1VQPRR6NolTB22aIV2x7K5JZDFhG9lxbMId?=
 =?us-ascii?Q?oRl5MNvMx8bmdKPvbUFjbtJ+qy5TFbQuy3Kf48/xMG3FYj/BxV6DuhQ0Z73/?=
 =?us-ascii?Q?B6wyxQNYirc2iGyTeQNkKz7YlzvyjGcPxVoKV3SvEDddg43Tdrx6?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 707c98e2-0cd2-4f06-6a95-08df604cbc7f
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:58:00.9064
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9zGpQ78N5Qg34r1h+F3MlwAE+vXHH/2/B701sGPlG9TEvRsussfmm3RcOUpaNXkmhDdUA2Lolra0yFy7hf3C4UiytyB2KDAG8ojE4fkm3Jrhpw/CEARa70HN7FJBQ7ed
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:08 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25463
Content-Type: text/plain; charset="utf-8"

From: Nicolas Dufresne <nicolas.dufresne@collabora.com>

commit 86c256be5848b2515702832ce93f748d9ffbebea upstream.

Fraction bytes-per-pixel exist for some packed format. You will find
notably on Rockhip platform that 10bit data is stored fully packed,
meaning that there is 1.25 pixels per bytes. This can be represented
with the fraction 5/4 and can be used to scale the width into a
bytesperline.

Signed-off-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Hans Verkuil <hverkuil-cisco@xs4all.nl>
Signed-off-by: Mauro Carvalho Chehab <mchehab@kernel.org>
[tm: Drop from the patch not supported fmt changes]
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 148 +++++++++++++-------------
 include/media/v4l2-common.h           |   2 +
 2 files changed, 76 insertions(+), 74 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-cor=
e/v4l2-common.c
index 4dd75dae2484..b661edcfaa1b 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -235,85 +235,85 @@ const struct v4l2_format_info *v4l2_format_info(u32 f=
ormat)
 {
 	static const struct v4l2_format_info formats[] =3D {
 		/* RGB formats */
-		{ .format =3D V4L2_PIX_FMT_BGR24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGB24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_HSV24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_BGR32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_XBGR32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_BGRX32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGB32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_XRGB32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGBX32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_HSV32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_ARGB32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGBA32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_ABGR32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_BGRA32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGB565,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_RGB555,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_BGR666,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_BGR24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGB24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_HSV24,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 3, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_BGR32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_XBGR32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_BGRX32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGB32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_XRGB32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGBX32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_HSV32,   .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_ARGB32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGBA32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_ABGR32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_BGRA32,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGB565,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_RGB555,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_BGR666,  .pixel_enc =3D V4L2_PIXEL_ENC_RGB, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 4, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
=20
 		/* YUV packed formats */
-		{ .format =3D V4L2_PIX_FMT_YUYV,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_YVYU,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_UYVY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_VYUY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YUYV,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YVYU,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_UYVY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_VYUY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
=20
 		/* YUV planar formats */
-		{ .format =3D V4L2_PIX_FMT_NV12,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_NV21,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_NV16,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_NV61,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_NV24,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_NV42,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_P010,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 2, 4, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-
-		{ .format =3D V4L2_PIX_FMT_YUV410,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 4,=
 .vdiv =3D 4 },
-		{ .format =3D V4L2_PIX_FMT_YVU410,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 4,=
 .vdiv =3D 4 },
-		{ .format =3D V4L2_PIX_FMT_YUV411P, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 4,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_YUV420,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_YVU420,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_YUV422P, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_GREY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_NV12,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_NV21,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_NV16,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_NV61,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_NV24,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_NV42,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_P010,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 2, 4, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+
+		{ .format =3D V4L2_PIX_FMT_YUV410,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 4, .vdiv =3D 4 },
+		{ .format =3D V4L2_PIX_FMT_YVU410,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 4, .vdiv =3D 4 },
+		{ .format =3D V4L2_PIX_FMT_YUV411P, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 4, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YUV420,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_YVU420,  .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_YUV422P, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_GREY,    .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
=20
 		/* Tiled YUV formats */
-		{ .format =3D V4L2_PIX_FMT_NV12_4L4, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, =
.mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2=
, .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_P010_4L4, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, =
.mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 2, 4, 0, 0 }, .hdiv =3D 2=
, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_NV12_4L4, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, =
.mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_P010_4L4, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, =
.mem_planes =3D 1, .comp_planes =3D 2, .bpp =3D { 2, 4, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
=20
 		/* YUV planar formats, non contiguous variant */
-		{ .format =3D V4L2_PIX_FMT_YUV420M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_YVU420M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_YUV422M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_YVU422M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_YUV444M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_YVU444M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .hdiv =3D 1,=
 .vdiv =3D 1 },
-
-		{ .format =3D V4L2_PIX_FMT_NV12M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_NV21M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 2 },
-		{ .format =3D V4L2_PIX_FMT_NV16M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_NV61M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .hdiv =3D 2,=
 .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YUV420M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_YVU420M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_YUV422M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YVU422M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YUV444M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_YVU444M, .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 3, .comp_planes =3D 3, .bpp =3D { 1, 1, 1, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+
+		{ .format =3D V4L2_PIX_FMT_NV12M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_NV21M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 2 },
+		{ .format =3D V4L2_PIX_FMT_NV16M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_NV61M,   .pixel_enc =3D V4L2_PIXEL_ENC_YUV, .=
mem_planes =3D 2, .comp_planes =3D 2, .bpp =3D { 1, 2, 0, 0 }, .bpp_div =3D=
 { 1, 1, 1, 1 }, .hdiv =3D 2, .vdiv =3D 1 },
=20
 		/* Bayer RGB formats */
-		{ .format =3D V4L2_PIX_FMT_SBGGR8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv =3D 1=
, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGBRG8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv =3D 1=
, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGRBG8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv =3D 1=
, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SRGGB8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv =3D 1=
, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SBGGR10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGBRG10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGRBG10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SRGGB10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SBGGR10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGBRG10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGRBG10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SRGGB10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SBGGR10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGBRG10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGRBG10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SRGGB10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .hdiv=
 =3D 1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SBGGR12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGBRG12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SGRBG12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
-		{ .format =3D V4L2_PIX_FMT_SRGGB12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .hdiv =3D =
1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SBGGR8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGBRG8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGRBG8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SRGGB8,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER, =
.mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SBGGR10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGBRG10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGRBG10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SRGGB10,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SBGGR10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGBRG10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGRBG10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SRGGB10ALAW8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SBGGR10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGBRG10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGRBG10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SRGGB10DPCM8,	.pixel_enc =3D V4L2_PIXEL_ENC_B=
AYER, .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 1, 0, 0, 0 }, .bpp_=
div =3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SBGGR12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGBRG12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SGRBG12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
+		{ .format =3D V4L2_PIX_FMT_SRGGB12,	.pixel_enc =3D V4L2_PIXEL_ENC_BAYER,=
 .mem_planes =3D 1, .comp_planes =3D 1, .bpp =3D { 2, 0, 0, 0 }, .bpp_div =
=3D { 1, 1, 1, 1 }, .hdiv =3D 1, .vdiv =3D 1 },
 	};
 	unsigned int i;
=20
@@ -373,7 +373,7 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *=
pixfmt,
=20
 	if (info->mem_planes =3D=3D 1) {
 		plane =3D &pixfmt->plane_fmt[0];
-		plane->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0];
+		plane->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0] / info->bpp_div[0];
 		plane->sizeimage =3D 0;
=20
 		for (i =3D 0; i < info->comp_planes; i++) {
@@ -387,7 +387,7 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *=
pixfmt,
=20
 			plane->sizeimage +=3D info->bpp[i] *
 				DIV_ROUND_UP(aligned_width, hdiv) *
-				DIV_ROUND_UP(aligned_height, vdiv);
+				DIV_ROUND_UP(aligned_height, vdiv) / info->bpp_div[i];
 		}
 	} else {
 		for (i =3D 0; i < info->comp_planes; i++) {
@@ -401,7 +401,7 @@ int v4l2_fill_pixfmt_mp(struct v4l2_pix_format_mplane *=
pixfmt,
=20
 			plane =3D &pixfmt->plane_fmt[i];
 			plane->bytesperline =3D
-				info->bpp[i] * DIV_ROUND_UP(aligned_width, hdiv);
+				info->bpp[i] * DIV_ROUND_UP(aligned_width, hdiv) / info->bpp_div[i];
 			plane->sizeimage =3D
 				plane->bytesperline * DIV_ROUND_UP(aligned_height, vdiv);
 		}
@@ -427,7 +427,7 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u3=
2 pixelformat,
 	pixfmt->width =3D width;
 	pixfmt->height =3D height;
 	pixfmt->pixelformat =3D pixelformat;
-	pixfmt->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0];
+	pixfmt->bytesperline =3D ALIGN(width, v4l2_format_block_width(info, 0)) *=
 info->bpp[0] / info->bpp_div[0];
 	pixfmt->sizeimage =3D 0;
=20
 	for (i =3D 0; i < info->comp_planes; i++) {
@@ -441,7 +441,7 @@ int v4l2_fill_pixfmt(struct v4l2_pix_format *pixfmt, u3=
2 pixelformat,
=20
 		pixfmt->sizeimage +=3D info->bpp[i] *
 			DIV_ROUND_UP(aligned_width, hdiv) *
-			DIV_ROUND_UP(aligned_height, vdiv);
+			DIV_ROUND_UP(aligned_height, vdiv) / info->bpp_div[i];
 	}
 	return 0;
 }
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 1bdaea248089..d278836fd9cb 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -480,6 +480,7 @@ enum v4l2_pixel_encoding {
  * @mem_planes: Number of memory planes, which includes the alpha plane (1=
 to 4).
  * @comp_planes: Number of component planes, which includes the alpha plan=
e (1 to 4).
  * @bpp: Array of per-plane bytes per pixel
+ * @bpp_div: Array of per-plane bytes per pixel divisors to support fracti=
onal pixel sizes.
  * @hdiv: Horizontal chroma subsampling factor
  * @vdiv: Vertical chroma subsampling factor
  * @block_w: Per-plane macroblock pixel width (optional)
@@ -491,6 +492,7 @@ struct v4l2_format_info {
 	u8 mem_planes;
 	u8 comp_planes;
 	u8 bpp[4];
+	u8 bpp_div[4];
 	u8 hdiv;
 	u8 vdiv;
 	u8 block_w[4];
--=20
2.54.0

