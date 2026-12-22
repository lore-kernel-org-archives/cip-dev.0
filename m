Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.8])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.201.1797958778463981380
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:59:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=tMrMWBWK;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.8, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VrPxCIvczr9+LQq2ysfH+egNQIQaFXRs07jkhtX1ej6j5HG8cwdD2yDh6wDun4SIHia4TeYCAO6J04MVDguD48lcmE919Ww6gJce9d3o9oOLRmr6AlTBNCSKW3Do3wQ/su7Wa0oVd9m4q7TgWm6lGuoeddfSdKwBJdniDEMqQhjBRMIQKPuFaPXD6520BcnMUjq3NTzl5Rm4Q/q2zg6weldGyyB1Kji5W9CZ9/PSjQEwV1UYZO2mwgk+VWtXydc/Gr0Nf+IY6abHzhqLMkdCqZ2tCBasuc/XLqbDEzj7VsCjAQSTFaMdlMRTWj3YJV/CiEFf9NARK0M6O0wwBqIJCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lqVAUuxG03XmMKgrCsNlGs2bH8/nnQF+Me30oRU8jvI=;
 b=Hr+EaDgcCobGH7HneqahiqQqykDFLmlE0igilI2i7qYU0tz8SzRSQj5mZtMs8a97iVpMADgowSmlsv/Khsd4XtjK8Bjgb86Tcshen4rFsmPwfQQMnlMd89lJJ58Oq+t4d3Wgpqr9xr69UYOnVg9hdaZCC1I1mJmYefM9HS2QrEljVYBAx0Cprugi6XaCGgZyYo5ScZcSmi0dgHppciIzU2NXOsgaL8Q/0Mna6q6OmjTmiJ0mxbkri2nwRoDaJBJ81jgITqQa4rMHJbN0vifxeDLtBUo7c16X6OQB9fUAWUK8B/YVq/g6GD6umeYsShOYFOzpknS6jX7QF7VPm2c3Eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lqVAUuxG03XmMKgrCsNlGs2bH8/nnQF+Me30oRU8jvI=;
 b=tMrMWBWKLOBdNnxfYCKwNjb3XdGpDgkZIjk/yrkKroQYIM7INhu1jDuC4b+JWF9ZXpig/4U0WKv29muSulNgCAfFwtpLkbRMEj8lGm3wXrtUpE8eVOP4U7p2ZHwIMTPSKpzYZARBvg/hhhTRK3umFbs1j87/HSckLtvWmMBNfp0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by OSAPR01MB7398.jpnprd01.prod.outlook.com
 (2603:1096:604:143::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:59:33 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:59:33 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.12.y-cip 0/8] media: rzg2l-cru: Switch to v4l2_fill_pixfmt_aligned()
Date: Tue, 22 Dec 2026 17:58:57 +0100
Message-ID: <20261222165905.2453505-1-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0439.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::12) To TY7PR01MB045388.jpnprd01.prod.outlook.com
 (2603:1096:403:405::18)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|OSAPR01MB7398:EE_
X-MS-Office365-Filtering-Correlation-Id: 62a38558-d9d5-4c77-a424-08df604cf3c4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: V3Fj19Yx1qfRcSIYfbriQ/CMJFjjg+83w5X1JhzDj3+pY2/331dWUtWpz83RnnXi5O/B3e24p38PdmGdnG4iOesDmhx3fR6J3G0S9EECuTyWD4zWV5nG0fawLl3tnuXniq1OKcWONIFUN6twqMbLxtGStF11mEdbUpC87BhZgXCd866tHylYmhNdOfvEMVUrc43yLgHeOKH6QYKGdRU7ImmmZy9ZG9czZUUFWP7AY4SV47YpdhJaBaI+9UCEjRn6kK16H910xmh9tEc2AbpGk29XJcbiT+Pbue5MGzeZ5QYU9jifrHFV1shyneXNgh2vzy/DIqTzvMjXNci8K2vQSB4Lwu90okNqpraBF3xKU2N4tMNLW63dWJ/GvXG+Yt1AWMbjodVzcC20ukpKmrFTwjx3WsoVOO1kgX4IQVU761eKu/56RQC/KZCaDMwB04HmD7D+dIqdKElfrS+ovzjHhw3w/U65jAoI3IwBBWowaRvRppfoUsAvZulkiAzCXFHdl6XdvEH37gwSGA9hZ9prSQl6Q+UwKYZhpFpF7IXwfYvSf3kzrn0T4BP15pFqQITAO54mz2CpUBz0s9QWknE4qrILEh+pWLepTojttxd2eARmyPm3YhurtuiJKRemb42ZL9BqD+dw7bqP4UdoK3oKDJlZBmiIHm2eZaHwMF82ECAAy0Bn906XIHkmW+hJwW4A4cirenYRramCNFnWuvobZdKESi76L4Q4C2u0l0jMOPY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UcIvbCqwuvwuQxqRkhi65qzXZqIyJ0Y8LHwpMs0iUs+91SmiAvaEOZpOO6b3?=
 =?us-ascii?Q?2oMfhgScn485mg4HBtJBny9MU+2uZ3wt2sXIgabvNu1u+fVtlhzZCUhh+YLl?=
 =?us-ascii?Q?IBglCQtoKhx/tA9p6sMw8WdjFVKaSVuSkGWRPmX7gnlZisotr4cfIdJp9Rq+?=
 =?us-ascii?Q?NR7paP5CjDh1l62Erm1idMN+KAEDbCa86TLn+ehiY6Aqj/opao/w3IxP10Vr?=
 =?us-ascii?Q?71fsvhrT267XnLWYeXTdsOcGqmV63307ilBKRxhmiDViZZr6D7DIrXse3/IA?=
 =?us-ascii?Q?m8BLNHeL6M2OsG3eypDDhr6NsZN7KcGxr3BQor9a5yu0feVSeAPei5K7x/O9?=
 =?us-ascii?Q?YNv4MpHyCLtXB4iTJZD1ObBFhcBvyxEmBxg5d7GzgEEa2aPZuKJKqpGmMBSy?=
 =?us-ascii?Q?wVbVEpUaoSJ/LC+W+ToOR+7T9st5LdHqypcRP2TqhEoGsYSwK68MyYc0vm/X?=
 =?us-ascii?Q?hJgeHkvVGKafkmdim+LqV1QO5SNly6ca7bjpDOQyRbdlC3GJ0mjYMLM427nm?=
 =?us-ascii?Q?XQ5gGCQWsMKsaRMZyuA80f6/FN4tsbh09ByuVVujQmSLAtXFO8OpLVL6Kc0H?=
 =?us-ascii?Q?Wz+XehFkkrfP6yp8K8UfvUldPsVQUvOZTEcxgNrX8iNP8DvSga6WRkcacvsK?=
 =?us-ascii?Q?5ncoV2qM7j1TxwzSV/2be1ZW+2Yd06zGouWJDUU3FxfwrtjBkJox/RGTaxuF?=
 =?us-ascii?Q?PgkxcDuXgFGGax34Jl/8g6yWCCq1B1ybseUczjt5E0oNPVtjxdrBuG7NH8zk?=
 =?us-ascii?Q?56axF+P3ZS0mG+UVH+Cs6qpRgt6FNjoWdUiU9k9lib97sKbWZJit99qb16H2?=
 =?us-ascii?Q?UrhG7z24itgMC4CLntT7pKq9O9uxKOhAqHaYM/MBENkypKSiSngQhH50K8Dj?=
 =?us-ascii?Q?3yFjE5UK0ULV+qk2mUEtIgbCiUMVpDPfZHCP4aGydEl/Sj4v2MB0+RkWRWvT?=
 =?us-ascii?Q?Wr7TNlRQt2fABamnu6vTBO6ekeLRt8cyfJVpIVYKYu5eu7WBapGflztYZbh1?=
 =?us-ascii?Q?mMqgyM2D90k4z74a13xFZIfK70Kjf0IkZ2UasG/P3ZuOojzq7XbesWHRUyz4?=
 =?us-ascii?Q?cMuwb8IXnSRz/L0BvW1cgCrP3zf7VrKQrxzq05biUVXMaPd9diCVTwN4ZKbj?=
 =?us-ascii?Q?pZ3KHeCf6tocM7XmI7f7tpIceejZIviXLCtya6CeLxFdvlpBZ4gO6CUXTUKa?=
 =?us-ascii?Q?Qh6OPkuG7uwE8ygJ91apWcEQF9AWzLs89H4+7OSaUaQqIhDYPtwWjFrke/LE?=
 =?us-ascii?Q?5MJSjiBknTbuTriLTQUflfg04L20LpoLlzXbmxKDDz7TMcPPwj31D6tsOVik?=
 =?us-ascii?Q?F5O1PPAIg+dPl0TnZeqXmvpuvTcG0hY/HzLhXYHME3NB8EDoeYY0sNdLjB8z?=
 =?us-ascii?Q?bdoq4Zox12bK8VpOpfbGwc7t66tDbplapGyhrKZ1IR8Gc/bybyyvZx8dd3Di?=
 =?us-ascii?Q?+Wd8Ra33E6kPsBRWyEXbVZ0SsAR6Gdm20f8hbLLPQ3TM7Y8odfIKaFCpvXr2?=
 =?us-ascii?Q?Wg//Uk9WBQmC18FlW3dVBiu3VW/QciE/j1+l/f6CH8B1T06OGX0w8vqzqsym?=
 =?us-ascii?Q?spuqzTkyzNtUawOgxDLe5j+tqiqablU433vGzYBTRuCC/cUCTqTgSF2DXCkt?=
 =?us-ascii?Q?vuzlWJIUMfkm5DM8UFwx/CzXbrBq7Y8Vnx5SnYJBB9KHnoJC+iIgjHYNuqvz?=
 =?us-ascii?Q?9xl/yaNy9Of3L4bCtUy3jAIe1Fb9slvwhG47GDtj2cYFBy3CpE8RIpEdWOlK?=
 =?us-ascii?Q?oLc9I6d3vyXuBtrZsIdmKzMaAgMaSnCDf7OQue+wAn/ppKG8IRjF?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62a38558-d9d5-4c77-a424-08df604cf3c4
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB045388.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:59:33.9076
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3vNcR+EYhB4oxHuePy2FxCx1TaAy5B/Nq1JaOx3/FL/koV/iJC4PNJ1SwKiXNfaTP/99s5nKBI3CwP61TGDkI46G5GaX6/bS2QIdZ5Yo2Crm+m2iHtJs3qA/yYD7ZYJE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7398
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:59:48 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25473

Dear all,

This series backports the conversion of the RZ/G2L CRU driver to
v4l2_fill_pixfmt_aligned() to linux-6.12.y-cip, along with the related
v4l2-common updates.

Kind regards,
Tommaso

Jonas Karlman (1):
  media: v4l2-common: Add helpers to calculate bytesperline and
    sizeimage

Sven P=C3=BCschel (1):
  media: v4l2-common: add v4l2_fill_pixfmt_mp_aligned helper

Tommaso Merciai (6):
  media: rzg2l-cru: Align bytesperline to hardware DMA stride
    requirement
  media: v4l2-common: Convert v4l2_fill_pixfmt_mp() to static inline
    wrapper
  media: v4l2-common: Add v4l2_fill_pixfmt_aligned() helper
  media: v4l2-common: Add kernel-doc for v4l2_fill_pixfmt_mp_aligned()
  media: rzg2l-cru: Use v4l2_fill_pixfmt_aligned() for stride alignment
  media: rzg2l-cru: Replace has_stride with stride_align field

 .../platform/renesas/rzg2l-cru/rzg2l-core.c   |   3 +-
 .../platform/renesas/rzg2l-cru/rzg2l-cru.h    |   2 +-
 .../platform/renesas/rzg2l-cru/rzg2l-video.c  |   8 +-
 drivers/media/v4l2-core/v4l2-common.c         | 116 +++++++++++-------
 include/media/v4l2-common.h                   |  77 +++++++++++-
 5 files changed, 151 insertions(+), 55 deletions(-)

--=20
2.54.0

