Received: from TY3P286CU002.outbound.protection.outlook.com (TY3P286CU002.outbound.protection.outlook.com [52.101.229.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.157.1797958682147404847
 for <cip-dev@lists.cip-project.org>;
 Tue, 22 Dec 2026 08:58:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bp.renesas.com header.s=selector1 header.b=a4iOmo+K;
 spf=pass (domain: bp.renesas.com, ip: 52.101.229.56, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k205S2WuP3rlcUp6JHyauWUtY5ngiFdqWVMfFvxSFSYnBwWfB/y/jq4mjLTwcCZL7/6lTNBh4qeKs2Z+JWouF4LRXp1HaRRQ54GBD6jDRAm8r+jW30Bwq8flunX5DLhTKjnwCybtpxWRiLuG6RfxAM2VVbdYAPcUoYRLHUiB8MxKUXCP/4S1607EgZ1I/rsAQ/ndySsvTdxMeXeBpYw6g7nhvZF6IvC+8Cu65WfxK2rpAIqoXv9z+HZIsSgaNLt2CRW58S1Kar+Ott8anSgn0pX2LSX21RFSPNlo9z5XF1V8PqwtQAwFs6a/H7LXfMyM8prAlqJA6j7a/BGtOWTeZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+yblE6tlsyr3l+Sv5UEKQhUGXDl/SFZb4KlVlT/LIU=;
 b=y0x7wa4Z+OGg550DgRyVHN168yfusJ4aHHAXJ7h6MT0sXSkiF/0xh6+HqqLdoevnsSz2/WUhY0/70My9ewIoVsHfiPyJVsmtlV7WlOhlmkFDZU7JY7uXGgJRoKZiBpseRHycKJxXp1R8MbkLyKjYqV4BdCoBvrL1B+UrjEFa2e7+t+DJRVcFUa83++z2ECARrm5Lo4LNJ/a6ic6atye3/mPVFgpgLjLbqebDX1rrBYheeQ4H2mE9pfZyA2si5rwdAlVGfMLh/R9QFICX6q3J4BwayjNYCnQDnPHcEEocCnMSxpwJLpdhsXSVwSIrJNEyKHQ/P7AxKKDzBc9NE/UIaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+yblE6tlsyr3l+Sv5UEKQhUGXDl/SFZb4KlVlT/LIU=;
 b=a4iOmo+KgbWgQaUFTmqQZi+fH4dJqYmAuByLmPJDcS2Bu1k+mr5xmq7P+aVieyzfRhBVfC7WHvpO6wJ9p+97XRAfoGRlPzS2zB7Y4Ywhl6ht5pCwxc/pTYsHxggFS0POe4a+mf8IXKLAZoBN3zch6C8OB8rKyGAW/noRKgSTmls=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB12619.jpnprd01.prod.outlook.com
 (2603:1096:405:1b5::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 16:57:57 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:57:57 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Pavel Machek <pavel@nabladev.com>
CC: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: [PATCH 6.1.y-cip 00/10] media: rzg2l-cru: Switch to v4l2_fill_pixfmt_aligned()
Date: Tue, 22 Dec 2026 17:57:20 +0100
Message-ID: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: ZR0P278CA0006.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:16::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB12619:EE_
X-MS-Office365-Filtering-Correlation-Id: bb69701a-f6da-49da-2384-08df604cbad0
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|52116014|366016|23010399003|18002099003|38350700014|10067099003|261026140227099003|261022105027099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261021135927099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: xPeGvSNcxmmzsYGdg80MxJJ90jObIIKAKadjRWi3q4D+cYvVTrUQ1C9wQAWOXcc936OGOZtI/56uCOO+QBrd5ebzpWETlylHLMfEzNN4RYQ5aTyxTX63+OQNiJlcnNrRCAJ99fKe3v4OXo2bZrQ3PbSgNieDW5/6dqTIE00PyTSlI3Jtdt3izbHJpK3VHB8Tc0UwKLh7675+79hx/DDDjBllJRz9ltLonKFlM6HA30Yzo7XbkaHrJfvRs4lCY+1Aq2Cv62hEKy5AFJ/RVuhq1NSgPZRClXPxhr/fwahK8WPi2UqG7ikp3DeFRXu3RpNfKFZcIKUpiVytWJoNudAV52spFINQlof87gzOjcxAiFv3HpwBjO8xCUKamwUADEIwQP7LUeZUg/boOJ/LP5tjmUzfw3vz2qjxd47voweKDTUaMXhYgWICPyuPgBnA0py0n+IdTJkAGFeGlNt1agkEfsMgo3g/tr8qtZ7wEREEKh5UV/cS3bRbhvzngkg1/kpb+Bh4mWdchMP5ajJ5t/V3a735bAxiCyD/0M2855WFTKwL82OnXCfazLuz5q5S4znHeqay4VeVhbEyv4zoJvMFnxbLVi/YaDO57vxAIcqPxSvhhahsrAmqbLB7epq8fH9kuBC8Y0Xa0xUPvGxBEsqvg+D0BSryyYrzhr0fd4V5oL4bGci/ZbLHZr6Tc3qWrKpDOaKbsUDo/Wq1jnGwJ3KOxFkEtVEFeSmJtjO19Q4g1iU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(52116014)(366016)(23010399003)(18002099003)(38350700014)(10067099003)(261026140227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021135927099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7xUVaGEGFULT1ykjfCTo39lJhci+CJ4fgyJ3rHl1NK3Nu8EbtGxpMQSuqa67?=
 =?us-ascii?Q?i74cOF1NTL8lSQTY4WU6BpwPfLFszpvXrR7F/qNcHrokL58YIR2HR4jbqrB9?=
 =?us-ascii?Q?3KYoQFkwHwM9D8eSjks1tX49Kz2pD+eKH0bmiSbcbqvGtlzHN2WmRsYesrs7?=
 =?us-ascii?Q?m/Wxce9/18RpBnAUrsaVAbrLd2kNVSISesiDMZS286au3YcAvqanIqCL3+CT?=
 =?us-ascii?Q?yMSLmkYYl4I1mcwxzGdCqryGOYitVi+HKCvvFfCA1+4MriX5Zz86H0PlsBp1?=
 =?us-ascii?Q?6pxZZSPPsJnhhvEms0vW0RjMUuLPR7BoiXmSAtuVPYbh+DQMDa4YLlW4S3ft?=
 =?us-ascii?Q?iNKoR7TgQfvLHcvzDCKWaA419eRAPv0ZsBrv3GZ34x807ltWKmjjopw91hnD?=
 =?us-ascii?Q?hQ/6ubnwf+vsKCDMGa+HZIIw859XCG3R+ihuUiT2qLLj6mjGsXgOp+17bR27?=
 =?us-ascii?Q?vZd9JryLOkr6f96+M6BAsPMwvICeK184EW5n//0HPmpuiJ1NL1sjfh201ayz?=
 =?us-ascii?Q?48Zo4cfy8dFl6/20ea71g3hAdv2TQQ+ESps/6YYfLCcJlKi+bzf4ynDisru6?=
 =?us-ascii?Q?MJt2HG44ppuQpOaUWw2oN67SWwKkhSfGA6tjnsgmNMQZ5CAgvvJezVFUViXd?=
 =?us-ascii?Q?/aTsvzyFF+gK1lmAx++9YwpymPciE5WCXWLJSvbPHSNnkAosh+VX305+0CZk?=
 =?us-ascii?Q?IfT6JjkU+0Of17kUD4nDmXitDfHK93pY+R5kAAzrRJs6DX5v39Bt5ytW8yCG?=
 =?us-ascii?Q?C+d2Uo529Nr3tqJNPAFxt87JEPcofqMCAKzoGUJRLHkQgd9SBNoKfKj26QaQ?=
 =?us-ascii?Q?dkhLUwUNUVGgkpMy5G2NBQ0KJIrutMIWOOnldNt91VtxJ3NcS6pdboFaLHIN?=
 =?us-ascii?Q?SYJ7i93ugTP7qzgLqjJkqvnOMZoTCKdnucZbKC+i8jUhPexzqLcRwDuY5CP1?=
 =?us-ascii?Q?w0KzyN52dcWfmIbbWOrRt76dyWfZ+D8ysaxTqhYbFWzVjeFEmBmA93o+jwwm?=
 =?us-ascii?Q?huCL8HaTSVpUV35g6i3LLibdWSkbbfY3PkDKomek5o8m2XCPAxgpgLlNStiK?=
 =?us-ascii?Q?AUSseDyO5TMOqsay495UqM5I9iQB8UDOaK3cAgrF72fu6OY6P2BgKXOZDIWo?=
 =?us-ascii?Q?B6X3uKjXyJG7VfscxInbnu1inVDlU55MYhMvb8nqVwjGyoBk4oyroeXq/mul?=
 =?us-ascii?Q?p87BBoDrKETVcnVPsN26A5aUYfFXxBj7nAlkCuBHI+Ur1GziBtTHCZhTgq+2?=
 =?us-ascii?Q?BpGmk6HDtV2PNUF8iDH4EeyHXvXOUexu3ELklWXxum+99PakPv9UPGkAGlQd?=
 =?us-ascii?Q?XHFffoe1WdoNq/1T03QOnKQKiMMevq0HOpoSWe7e8O/Fd+WHYaSqf8ifAnap?=
 =?us-ascii?Q?MaQN3FtCZOwVJWbfolEEzCQeJxSwAXQekJslN38y8nZNSZpuvn+/+LhXwUsZ?=
 =?us-ascii?Q?OXLsgi+lsdFtYGek/7XjQ3YEnWH0JfSkCGiKgrNS25jED7ha7427KLmRC9fV?=
 =?us-ascii?Q?zRAykCSak2FJGh8P21q9AgQhixCF5jIpUk8qal47xN/eNDEYn/MpTtL67frD?=
 =?us-ascii?Q?OtOilz+g7f7X+lBIWVxe86DNbBSX4a7jmCAMCLAY5RQJE8M/7AGa37zwX6sQ?=
 =?us-ascii?Q?QQBFGP0Sj6NmMuBafVaCy8wG/kLtBgTHnBLZvq33um7z83Sz/wGFQHvVb+X9?=
 =?us-ascii?Q?yeeaAyg/kQbmdeIuLIQ/mDDnx36H6mFk0F3Ce5hqs8VBfJpleQq7yQrhKykM?=
 =?us-ascii?Q?bftQ1Bzp4kESL4eN2PEDHCUVMgfSsdJ30QucLFo7idx8RBf1TEKW?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb69701a-f6da-49da-2384-08df604cbad0
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 16:57:57.8868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8M0D+ZxltpKRBZc11OeC6aoml0OWTTtCiEFTn9NQSTmiWuy/0YeYz0+rLlHKiyca3UnoPLRXtrkKGs0iFtBDdSzyvH431PeVdGOvHnkgPPNTT3c5qrwc5hvQ7GEVBYlo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12619
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Tue, 22 Dec 2026 16:58:07 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25462

Dear all,

This series backports the conversion of the RZ/G2L CRU driver to
v4l2_fill_pixfmt_aligned() to linux-6.1.y-cip, along with the related
v4l2-common updates.

Kind regards,
Tommaso

Daniel Scally (1):
  media: platform: rzg2l-cru: Use v4l2_fill_pixfmt()

Jonas Karlman (1):
  media: v4l2-common: Add helpers to calculate bytesperline and
    sizeimage

Nicolas Dufresne (1):
  media: v4l2-common: Add support for fractional bpp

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
 .../platform/renesas/rzg2l-cru/rzg2l-cru.h    |   4 +-
 .../platform/renesas/rzg2l-cru/rzg2l-ip.c     |   5 -
 .../platform/renesas/rzg2l-cru/rzg2l-video.c  |  16 +-
 drivers/media/v4l2-core/v4l2-common.c         | 254 ++++++++++--------
 include/media/v4l2-common.h                   |  79 +++++-
 6 files changed, 222 insertions(+), 139 deletions(-)

--=20
2.54.0

