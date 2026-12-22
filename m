Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.206.1797958788365298840
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=FsM4QYrU;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.54, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MtiWCMMvte0nfxF89mur2xtpmBV56AbbU3xXDhiEPgZhh/BD7LXbAbwM3KsTHtJ/XOWUJyr3uvg2RUNW099V1sJ+Ucc7NtfTrUAGzPZlwDe5bWZxkxeuJm4CWVWOjdKIbOQHV0P25S7z4LCn4ZASCia3M7vISMwvrezeyg/0c4ZgsvcfiFm8KXwAYhHIeoidxXkBV6Phh2o+2jNnIDlayt61kMfjhzzvtUHcKua2ZzU+Vxwe9rAo5J9igqc8e/M82mJTeSQfwHJcQ/+H5s1MvDiLTd1FyQPkvFxR0WZUH1brdfFQ+wCTL8OWx6b/S4GCU8PJPzTX4loVFVyjOfAZ4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ir+oKcGpnF396oZnac45iEdglUt6rnYewjaijJEq12I=;
 b=Mz1szU5BVeuzBp34aUQtivv66v5SLY9vBMvHHAs4Rivfmexrpc0hgEytk/Z9R0SFinM5sCDuuA2k2jeTAOV5EI5wmd86oPTRBQwNcELp4YnE03oqo1aU/qKS0aA+IijSCitTjMKRI/gz11mAGZluzbw2b+mW/VlBoe3I4cZ7I0iO3nlkrI2u0FeWn1qEgz0zOtLk52lN0g+L1lSeYbVnubvKp12plQ1Dym5WB3QUqiSZdDNmqhuggDVrZ0nDuVvlVFgzkP3Ub4qmk5QG1yQ97iNg9OJaR7V6bd9itnNZq8U/PNhGbh61ZEasHLUE4QkpW1ZoRb0iWRAh/ltAia7txg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ir+oKcGpnF396oZnac45iEdglUt6rnYewjaijJEq12I=;
 b=FsM4QYrUkPO1k/zz/oqDIEt7vkVrTgbI4udFwGU3hxuYx/JcbPXeEboKqAfLFurZl+YgnSQ9d7wJY0uA47DN+vGWG3Uc4ZWRUcb9MJqEK8PUdkogxnSWdjzsZsMkisDIEMiCZ4ERVQmhnMozu131SQFmKFcsNz+kq+nhku7jreo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:46 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:46 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 4/8] media: v4l2-common: Convert v4l2_fill_pixfmt_mp() to static inline wrapper
Date: Tue, 22 Dec 2026 17:59:01 +0100
Message-ID: <20261222165905.2453505-5-tommaso.merciai.xr@bp.renesas.com>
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
X-MS-Office365-Filtering-Correlation-Id: 11fb5ff1-f5d4-4402-5b14-08df604cfb42
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|3023799007|18002099003|22082099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: MRYyedeVZSbF2FEg5sqGgOIUU8PJbgaOXtn6TJ9jjzrZEQJs3mxJK8cfSsIrKSj4pxlTXbRo/orK6ato6rZAdveZEe/E5R8k3TqcuMHThfLCEovhwT1uD4QuukIJb3mEzdxRhu/pWOaM8PQ5xIph7kcCFljVCXa60sOkiX8YXVKKWs4BuMLeuh8KrcSLqpjMHVnGH44rh9vdWBzEEP9rmxjAq9xSWv/D/nJjKyeTlcjJ/ClhoBqzRTgFG72rcKzniQBoRRjmJQmMAtlbT0qsX4Wy2T08NeNxlsTmyg9nmqqhY7JEYKVvBvgTVhL6Vf214Amui2YVf83yM+eeFD/3E/U0N0x4hvhZG5oNLhRgi59mkGWrY3aiI1voTIYS+SAhUh2HyUzqBX5Ov+Lp+GM6DNH9X/1JCvJNAaq1Yh5mDz5tgFJn4AYwwVGsnf5a43YsUiyX/rD/v8LeGnAPernwxCUrExO7cHNPE95ieQV63bPXV1XrBFC9M7VvsqQGJmBFj62W17+idwUyFGrJbhR2VBfa6Qw7x/Wx9otM2IACUWUgw7a8n437Ubs6h/p7/dhTx3qY/Ve8bQNE6y0nYwZie4kXQtadwSZB10rfuaYUniKiWQWJYhhIqW+gwAgjSnmZeWmzOT6eroHb8jlczKXVaLaKntNtaM45yHVY8Z11MIuZFB0Ib4CaYJYH0HIEKBO2vihKwWpEd/KzDGMz2DfLZI3C5dBiEd4U+aBcqX7R0p8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8zXBsonrODAFfilILEZF7aUYmRup6tnSKnJ5jzvmqXQCfZbub56XzRkH6nVa?=
 =?us-ascii?Q?O1O+017TiLPV9NGhnAcCMIRaICzOFunD3MlV+JbiSUPJ5LT6vY9zoXaT1mu8?=
 =?us-ascii?Q?0salKRXTalESO2Du8auz5Uy1hNi28ISJ7EJhWMT3ABNx+ghwmJKMorK3HDrO?=
 =?us-ascii?Q?77lSIHKDXWR6f+Q7dyCjvrT1DwJEkJlVMJ8o6Zz2v/aQ5MEZdtLw31WGeIih?=
 =?us-ascii?Q?thFU5TuNdvDCG01BZRzq1WcTNBjg2WtzN9l0WLmLzm9HLeskktHor8zEkihQ?=
 =?us-ascii?Q?US0mZJ/rpnOaKvBz7WeuhJ6FYuXW8174AIGh7LYWz/rC3bYVejFDThCFDwcX?=
 =?us-ascii?Q?TWpMVyGvX6UbVzW05kLRtmD9i5W042FFR9WqVDJ2z3AR96x5MGsvTijQOTIU?=
 =?us-ascii?Q?bQvWKQr8+8fOu4qBhDI8kgLotBj02g0BQh8dtdOGwaCQUpcV3xoVoJCpW5nE?=
 =?us-ascii?Q?xBSkPZ2VoCJlWqoOI1UC6zSQyPoS5R1yowlIJgXsVWKe4qKHz9iK1Hy0tmSn?=
 =?us-ascii?Q?/mYrOYtb3FP0AJJj9f7p/OfFRaN9j0hFbCE6RNIAMnmJMv1RM178SOxj9h5X?=
 =?us-ascii?Q?B7O07sf9u8HOyVd3PcCR7tvEOwd4GJ4rX4YFaHCxPbEiftJByhOAqsAA698l?=
 =?us-ascii?Q?N2NmNgy0/zpUjbj90w2bLwEzFurPA734yYwy5m18MzZB5JzzLR3HYAhcjDEU?=
 =?us-ascii?Q?et74RTeED+E8Af7lGJ669FkxRAV1zjG+fPZ/o9wrGmaUhM/BHzTuMq5uw1hW?=
 =?us-ascii?Q?5f761hsjzDrHxsjwNWHlWhfJz0MpUfYcuU/Y6Z3l/Pbc+MAwj/C/tQ7qKL/l?=
 =?us-ascii?Q?0rH+bvTkBnBVz7gdcBEu3vBGCjUZTluQko9xRyosaXEmxQ+/tBgity9GyxZz?=
 =?us-ascii?Q?C8PhIljkRq/r7VOxShQ0glzCcogK3hk1+/zyg6gq5dsE99vFkuLkH6jDIqMc?=
 =?us-ascii?Q?HbJsOf0ofZXdex8uP2OIJBPqjpAmrFJ5MYt8UKD1maQeFV+Hmh+++b87/wwH?=
 =?us-ascii?Q?6154rrndVUk1lOnfRsDgPVwameH0KG1Jaks+AdJpqj3UsfB3fQZMg3IyXnis?=
 =?us-ascii?Q?EZWS6HRjy0Vtox2uJvCaBJwvHJC/en45nexrNNuZB2saBmhbRktHQ6ll9L6v?=
 =?us-ascii?Q?B2b0CJhOmhBQYcTkmDAfDwzlPmT0kAE4o0Xhyzf5X5fxqTJi04SuOACCIt7n?=
 =?us-ascii?Q?Abg7Ig2KAD3SgJqZHiafBggcXDVGPaba/tUB6+gacdDwvVFyERSvkNvaeNwj?=
 =?us-ascii?Q?+5jSHzgBo8RhHWUNvmHZpE2Vqvt/9UbLUpS64/AOoftiqewH0H/6ihz2s8ZJ?=
 =?us-ascii?Q?pzpaxZpirkoJjcpZ2pb/sLU41aLNgtrPb9qn6qCfLM5moRaR/SXG6eYVOb3E?=
 =?us-ascii?Q?g6K3hSPJvUCkyxWHXs+Qma9YjYf4vvsHck1CikLL/ObCDVV7NkajIRnQoHGM?=
 =?us-ascii?Q?4JPXf5ENHJUSvwef9FCrDnWbJhbV7JUsz85EkNu8HDSHfpre3BBvj7Zp84kT?=
 =?us-ascii?Q?48KGyE2EFP839gCk+rcxmt9hS8DOb6uheffeJh7Pb+Eegkv4WvhW14gW84d8?=
 =?us-ascii?Q?2G7dOsqnJxOr32Vq/OWJL8fFsp45rivKDgskj3saNkxrAwURp+xOgTtU3tBn?=
 =?us-ascii?Q?ExQIwEhQQVeuULV+YAHeGwjBznL4ZxvYAR+dVJ5yifxw13MNjoQHiS72Yr/f?=
 =?us-ascii?Q?4NujnTAkBo214YsuUDOLUeEh29UJ3JC/Vg9msUJLxm4FL8XoNzWceaJvOkxr?=
 =?us-ascii?Q?Yal3Z20DDDzpI1fH+unuU/ZyFEjpDE7dQQpOlKhPsvaFwI5Y61nT?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11fb5ff1-f5d4-4402-5b14-08df604cfb42
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:46.3235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tc4/ChFvPXi+i+UI5r9OtzV5P2115MGyAKPiww7n2ubBO+ocf+q0Mvl3PiHWpJvpt17VppCDd1pnDYwRqKt0XD4q7TPL/ssWqaCWcQBvceEHhkC8NFlGylpKPBUjCTyU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:49 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25477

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
index 9336e4d2a203..ca4ab9cb5532 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -473,14 +473,6 @@ int v4l2_fill_pixfmt_mp_aligned(struct v4l2_pix_format=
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
index b2827f1350b3..82bbd56e8c1d 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -520,13 +520,18 @@ void v4l2_apply_frmsize_constraints(u32 *width, u32 *=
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

