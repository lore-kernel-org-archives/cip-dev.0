Received: from OS0P286CU010.outbound.protection.outlook.com (OS0P286CU010.outbound.protection.outlook.com [40.107.74.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.221.1797958794749985569
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=AQCZ/pTu;
 spf=pass (domain: bp.renesas.com, ip: 40.107.74.50, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gFpmhj6VV+HoeMGvAU7KwPfL984XgQ5lfwN7PaWi709RHid9PBjvXIEsPfYsInChfU8DOYHsUuYFNqKFtp5P0IBL2b9xlIEf+3zNWtWKrsWAhyovOILzte5NUcKUBnugGNHcT1GRhG7cJ37rezL5eIkelZl3cQoMlucqkkIc+ON6GVgqe2LA1ZG95+rI5L6/ku4xjkuVw3F7f8AXU1PW/UW1uM6SJTf9Pqutwru7oMtt/Am/r1TU+dpLQrCvh4kQ1cyIELRWDmmZazEMJLD1j0S/E/ZFWSaF4DeLRVP+YLD94xHdhwcd/rrsqj3ESS0Or+CyKf6Wp+SfX9UjCG1GJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eNx9gkC84RtbHNJa89XdPS03EvZwav6Hy9NflpMrrvc=;
 b=C8l5yCXFEyZ/PB51wXV2IrWCxteEOFARqSKqhXPP2WZw20i2gugR2ZhxuOKUwKfF5C5q0ZQFL8+yH+++zhmt7aZDK58eHHNr6+0gEETnmtl8PK++PMWVREWFT9Krb+j6M7AeJT+qem7ulNrJUWPGKOyEZDkPejWHGzWHBOOAKnvW7EQTNN156cs4oFX9dUlzr7dZ2WXdGHKVw2NnNJQuicUtQc7ClLgMuNgMcUt2ak9kMJ+1TGda7E1b9+71ikUW1ZzHW9G6eQJXHgfSES/lYWYFZGD8ldzTAocRwe8Z3DWdEGPNYDG1fyvETB1IDKS5eecB2z1S+5tlyMmnlrNsAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eNx9gkC84RtbHNJa89XdPS03EvZwav6Hy9NflpMrrvc=;
 b=AQCZ/pTup1ajiS1uSmWmFpvbJl9ZqirFFipBAHaq3LXaY85hqCHemsoc4Hq+qaxGcGA0m+KFvRYNDJ8rzGKROLHAu8a4OILJPdEZhtxVxbq69g82KIhfsvZPaaeqAJR4Dnrf8Dz9i/5/K+Vi4fgVaMLyFqOmX+ljFtHbMERaOrk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:52 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:52 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 6/8] media: v4l2-common: Add kernel-doc for v4l2_fill_pixfmt_mp_aligned()
Date: Tue, 22 Dec 2026 17:59:03 +0100
Message-ID: <20261222165905.2453505-7-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: d9ef978e-0732-4a43-bff9-08df604cff21
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: jQ6vwyElWxsIX8UY3V0p5FExb9qjhKgJT1PG2naWsw9SeqUf7qoLQFDB4dzYSWqbm44igzTgT1frgFNplCZwE5H7POZiTlZHc6kvZYx1wRFLT0NAPImvUsGDfkeL5AWuaZnyJNdeXcUNcHbzVPvn4IEOpFHf/bMdJWrB9fdtcw3BoLNodqyz4wEXdK2jlsPbltUuXFScSFP3KFERt8p4oam9sYF8/2wJPjnc3R61OzEnmfmypO47twAHZO5fVoiBy9VNbqD8i6ZN1v0bTWRh3DlMuqtQXAkiqsC/d+GhrCwcBeU/DrQMSEcRPZTIjQoCpEQfRVafN0GgwYY2KG/7X8OKCnyzk9X/LfbWKcATX1yqxHkoG0LCrouRwayKeRYv0fQkM0efvE9H2J7PDyQM3jbgwBMng9p9WBzcd1STHhv3O2j9uRTuZxH0WptJwctW8uQYIOQfMM0sin59XEf9IVzf++8Oqfh/w/t064RYnAOYMK/ju05/6GqitiMwJdDMvZItaW6LsVlqJEEit6uI2mmurxpy167x7LFuSxNFutCmPsYX5YbtQNIFhMqDBP8sUIcAiUfvcBen7urnG7ndgX1gd4DdWQUy8xN4oNwRU6rj0X9EJ4N3paOvlfTbY1KoMIgNNetRPqN5+EzBm9XnQwE9i4SMkxTciVQiuSwZtbH63AaWLy65ttD/jytVCPwqJI9z2RD338XxuwPwetY1SfEcvY7lqeTuaBTAw2flt5Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CwlFnAbE9zigAW726I2oO+nEFxbx5iZDm94RqYnnduAbovGvArTXhJniCWt8?=
 =?us-ascii?Q?a7wW7X92pE4tYmF4aNdPiVPMC2HNW1QTV/cNZe1JVdzU2seFlN4j8XF/cqco?=
 =?us-ascii?Q?eVcS2radtsrpxhx0VYUnxe+a8y3v9iCvmmbc38v4qxvYwNzdVpFPWB18Kgkn?=
 =?us-ascii?Q?DnrSPq91e6q1zDqzsj5K2TZV/EsPFiF/ZugcvQDtKeV0L95zxfMMOY2YRlRQ?=
 =?us-ascii?Q?kcZdbvBSpxWx97J1UfzzTauOMrNGHYEXdLHTivzS/i2WKfZLAJ1UjrxhUSXv?=
 =?us-ascii?Q?7tB9DZ+c1GZqR2WacyD8l5h+Fjubwoe7OC5tGY2xpSkwGwr7xqNchKJc31s2?=
 =?us-ascii?Q?cN0fB9/OahDW8S9RiJoNmYCw3lTClceIjNIo/KMywnLx2HfQ6/IcdXAVR8fR?=
 =?us-ascii?Q?7+BHvcRgWQ5aZYI1syGpnDRrIRxxOTC47efW00Y7it+vwm5NpQF3a3Lzlro9?=
 =?us-ascii?Q?jpXfTjt2uJyYbx4c65gQIh0e/TYpBvGPG0zHPOyVqipyDwbOa7zwWOCBN34T?=
 =?us-ascii?Q?VgfnrgvruxW0Rhk0dEp36spTXX79lclmsgUdKtss2vsGqhPeGR+VIP161bO/?=
 =?us-ascii?Q?neWsoOhlqZqSgpShC3BHa03sW1tuySgkd7ew65XtmGRo5criQtoScDhAlBHu?=
 =?us-ascii?Q?k0gN4rCzybi+sMI5l+Nr4GnA2nciyXuwGDyAw/5GiCFGXLiHTzaSVN8CQfRN?=
 =?us-ascii?Q?xRw414HO1fM9BCcE5vA06PH8vsquVDA0ysrOcZzOaF2whsGjZ/CstjmFHz0e?=
 =?us-ascii?Q?l9RaY3I2/t28DzdMO4RP+SP6Frg/bSGwXFlZjexVOxeez2UnJwGuEPzZDrz9?=
 =?us-ascii?Q?fvRDzwiKtauNEeFXlIgUzbEiGv0M5KBm4ucsoAQ8jK1FEUY8EGBQEoTEikte?=
 =?us-ascii?Q?DnwPVVMf2+cnLgTsmsM9TgnQkuW2x9HKyyPDuh371xXpZTnczta0FbZXcUQN?=
 =?us-ascii?Q?qMXowD4G+fg9TiShmii7W4qGqLc5XyAQE/ABNxooVXRyL+7ebBYHUR7opfPM?=
 =?us-ascii?Q?wXIf/q4RSwDp/Wyg0ePAjp6Z6lCfg6SFJcOQF27DDcxiNaOBb6Z63af0slSf?=
 =?us-ascii?Q?zKvrELsR0Gn4b+cxshjy6AGtQ9/jNBDJ8+Z5KhcoCX/iA0P2wHvmK9n9N6wo?=
 =?us-ascii?Q?oTO/9JSuAG6aP6f9LMJaHZVPrJauKJ3NFEiwXHErALTnmDCtu/CLGpaf5Mri?=
 =?us-ascii?Q?OWx51y+kE+gfLNzdKvcPzD/QNKS2G3FRqTPDyg8P0ON/pF1d+kQzgdeydTkT?=
 =?us-ascii?Q?P3oYBEb3E4zHzpK2zLioOoWlf/2Uj1tLhrM1rT0k0CqtHxCHdcwMPSc1P62u?=
 =?us-ascii?Q?puEWbS6ojVyvgDD3w8xYgp4CIWfYckVqTfBhdwbhxp1q67AUkkk7qOyelM7W?=
 =?us-ascii?Q?sx0R56BBz0tAhlbZe71ysHpFMLev1wsb0voSXEAUpr5PVCvfkiJJOmKJPHLh?=
 =?us-ascii?Q?pmdV1PYQb77Ohplw5SLnQv0J+KrZGFPma8k3Z6j2JpNnidjKzDZ+YzzGaQgO?=
 =?us-ascii?Q?57bcLrf8eonwPa2VZFrMcC5in0ASYjhrOqEQx6L/2VQ2H/SHhXxNlpOSxGwN?=
 =?us-ascii?Q?flCKkqQmW1ZTqkJ81xtZ957Z8qPWalOPuwhIK6ahFcQ6wyuA+ZG+F3KtMvXt?=
 =?us-ascii?Q?R4mujq2KOq0yb4g2JyUC6crgGQ1o6oEg2lPxVgq8lyIsuiAgSLwseT9LyuTW?=
 =?us-ascii?Q?e496KMUsZiFUOFUYS3wEBgosaIxV//+ex04BqYy97hGjgiP7HX1Mte+0oaXu?=
 =?us-ascii?Q?buNB3k8TFBg6A9TI4RnYCLGxeV6jcLRevYTXhh18GPc+lq8xcK/W?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9ef978e-0732-4a43-bff9-08df604cff21
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:52.7971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZY2sqvolo6TfuMm9g/P5inS7E5BreRTYAZR5bucZy1v+HvO/23oQ6sk7U2me2mT+5Muu0OuqYaTHiqMNkmHoNVByNHMklrqFqJRRIUNDFuJgYHCZxCaBw1sgPT96PjfP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:59 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25479

commit ef3081d495ff9a05ce146fe9288d01fc5c0baad3 upstream.

Replace the bare placeholder comment with a full kernel-doc block
documenting all parameters, the function behaviour for both single
memory plane (mem_planes =3D=3D 1) and multiple memory plane (mem_planes > =
1)
formats, and the return value.

Reviewed-by: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Sven P=C3=BCschel <s.pueschel@pengutronix.de>
Reviewed-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 include/media/v4l2-common.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index b105825bdb52..23b75c8e6cff 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -555,7 +555,33 @@ static inline int v4l2_fill_pixfmt(struct v4l2_pix_for=
mat *pixfmt,
 	return v4l2_fill_pixfmt_aligned(pixfmt, pixelformat, width, height, 1);
 }
=20
-/* @stride_alignment is a power of 2 value in bytes */
+/**
+ * v4l2_fill_pixfmt_mp_aligned - Fill in a &struct v4l2_pix_format_mplane =
with
+ *	stride alignment requirements.
+ *
+ * @pixfmt: pointer to the &struct v4l2_pix_format_mplane to be filled
+ * @pixelformat: the V4L2 pixel format (V4L2_PIX_FMT_*)
+ * @width: image width in pixels
+ * @height: image height in pixels
+ * @stride_alignment: stride alignment in bytes; must be a power of 2
+ *
+ * Fills all fields of @pixfmt for the given pixel format, dimensions, and
+ * stride alignment.
+ *
+ * For formats stored in a single memory plane (mem_planes =3D=3D 1), the
+ * behaviour matches v4l2_fill_pixfmt_aligned(): plane_fmt[0].bytesperline
+ * is set to the primary plane stride. The strides of all components are
+ * aligned to the @stride_alignment. To keep the chroma strides consistent=
ly
+ * derivable from the luma stride, strides may be aligned to a multiple of
+ * the @stride_alignment instead. plane_fmt[0].sizeimage covers all
+ * component planes.
+ *
+ * For formats with multiple memory planes (mem_planes > 1), each plane's
+ * bytesperline is independently rounded up to @stride_alignment, and each
+ * plane's sizeimage is set to bytesperline multiplied by the plane height=
.
+ *
+ * Return: 0 on success, -EINVAL if @pixelformat is unknown.
+ */
 int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format_mplane *pixfmt,
 				u32 pixelformat, u32 width, u32 height,
 				u8 stride_alignment);
--=20
2.54.0

