Received: from TYVP286CU001.outbound.protection.outlook.com (TYVP286CU001.outbound.protection.outlook.com [52.101.125.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27220.1798449334378079277
 for <cip-dev@lists.cip-project.org>;
 Mon, 28 Dec 2026 01:15:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bp.renesas.com header.s=selector1 header.b=Hv5PKFkS;
 spf=pass (domain: bp.renesas.com, ip: 52.101.125.50, mailfrom: tommaso.merciai.xr@bp.renesas.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLFQSs/FAZvcUGji7gcuGaZMDZu+wgxUSroVJ40WjcC+Oex95aHG3JmLHh1ykCzlUZx6DTvk5aR989rLdgRZQQ2Iv08rjXNFLN4YKR4FswxZHv+FJTvJC5T/sNz3SsOotUfBaiksZcVIFSxV4WYxGdh0yvGJyM4/3DTLzDZ1Y76dfW759w54f3qc4kGBwOFTAwkdxGitxW/lPjqG78LH6Q49dW0rHcOZPwtHq7TmvXcB6K8wjzvk95NcdF8Ybi+0r9ekoLSw0nK8pj/M7jQ/RWLjMd50pZQ3w9thvtZq5R/KgXXmPHl4ndQ1y9nJCVhmnBf5bxr2lImHmvslZokT9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+bPD0O5GbL4UyJyN/3kv8+78ViOFZxtzHZXAn6fnobw=;
 b=GSn+k2VwDu3b8Ri+dE6RiepOhM69+HhcQ5krFfqG12lqpKmmfDfQPQ7mG1CXZRaovWxL2M76TYM7NfrhAY/TrsKPQLqe4gTB4a5EhTPgZnan+u0i/YlLOYgc/D4dKPdIHqkftmYr1ahjABRcoLU+37SB4YGsuZbc41VoLV3qGk2Lh8Pzv+0OBzJTCWK2qIlHal7wPa94s/7Lks46Tv/xUcfwyOYgPVPvwOlRhvvvFKTwtNs4phqQ5Y+frcFw7tOU30T0NGu3ujZMveNbWofScDlLehwH8Za0iOamo43NcWy0TmO5YMNnT/pFnJ2/+nOfKkSFxV4mpb4HsbQJ/T8X1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+bPD0O5GbL4UyJyN/3kv8+78ViOFZxtzHZXAn6fnobw=;
 b=Hv5PKFkSjp8lxgULZqY9iUYfmUbjCUG6C9TKurtGnfV3860ewa29Ag+Nu0xwrd1Cs+Duvw2pO5XeSDbVTJuXr0g5hGJxeRlgcvQl2ywH6Uo/lNUB7f94Ynt6qrUc1SYLFjtrojSZx3cIHV7F+WIXEhHwmV/Qq3q4sUegk3RuLxs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYYPR01MB12840.jpnprd01.prod.outlook.com
 (2603:1096:405:159::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:15:29 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:15:29 +0000
Date: Mon, 28 Dec 2026 10:15:14 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Pavel Machek <pavel@nabladev.com>
Cc: cip-dev@lists.cip-project.org,
	Nobuhiro Iwamatsu <nobuhiro1.iwamatsu@toshiba.co.jp>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	tomm.merciai@gmail.com
Subject: Re: [cip-dev] [PATCH 6.1.y-cip 00/10] media: rzg2l-cru: Switch to
 v4l2_fill_pixfmt_aligned()
Message-ID: <azIooieUcCNMdipc@tom-desktop>
References: <20261222165730.2453319-1-tommaso.merciai.xr@bp.renesas.com>
 <ayw4jPb-9ajYAhqB@duo.ucw.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayw4jPb-9ajYAhqB@duo.ucw.cz>
X-ClientProxiedBy: LO2P265CA0489.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::14) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
Return-Path: tommaso.merciai.xr@bp.renesas.com
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYYPR01MB12840:EE_
X-MS-Office365-Filtering-Correlation-Id: 4adc84a2-5839-4ec7-0863-08df64c31dd1
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|261223233116899003|376014|52116014|23010399003|366016|1800799024|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022115727099003|261021135927099003|261022105027099003|261022075727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 0KOLc4ggUqqRXWWB+lGTzhZDTZG+QHA8UHBxQL8L2NaFLeQQ6Qztj5wlUVM8N6L7pIjgy2rkDoQZL4ZIz5KQfQgmjSI3oes+HZPsRtW+7O1OXucnqkisIyTzf3MSjRA3dbYISbeMM2IFqyI0A65VnDxBa4GFRkJjzO+0vpYMW/RlS9/0u1cpEfbTA9290zdk5cMf8A8KaTxTPC4/QqnszlYtjPmiu4HwKycUZyAyKC6hnBAGtGS1uXUvoH4+iobh1CTu+q+aa2zFYOOcDzzyvuIWfOv+WCXzLCi+mCXJoT4GNBmHlxu9aGYoB4TkaxQsMf3GkDqkx82qvqcOK0yKnDoBY+P29UkGdqibaoZnvnO4xm5MNK6gHkk2xY/aq99yxJ8CY3ApIMj5xwydWOY3UXNv3KYfrikzXtz5p/H03HbTDBh0Hh07jbHh8LhAGetr2DBp1kjKs5UpdL8cKQhAhPOGl/CyOuPRDTOo+UxZQrDdrXzq7DoVNieyZKvUKyWcDY5P3oDK84tmkqdgYXLQDmLfO/cmQ/Tz4XbxNJQdHv0UoffmE8N1kNzCRG2WuCt72GEPizm0M8fRKA/1Toul2CPwN089PlEVThAkorTAT4MjpwSEnsvkNenG0Tmf5xsJ+pJBcfLgS5Fy7GjMLgaWgAehksmxb1DODDUuPaGu2t8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(52116014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022115727099003)(261021135927099003)(261022105027099003)(261022075727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PYsEegF9+/Cv9FH9cvIQEuywkb1/9zrBPWsc0zoWlj/OkPFtlhx7S7Rx0g9/?=
 =?us-ascii?Q?+GcruTnVDI1VjFY3SssFUJHnKfVZcloAQ3SL3XoO68Lw16peDp1vawNwTior?=
 =?us-ascii?Q?cqBadJJzfzxoNfGuISKZ53LYCSIzIIHk361cd8nRBEHXl/VAIGXV7vxCBq47?=
 =?us-ascii?Q?1AFisLmcglDK8JDJIBvRGdIkYS+/dBwO86YgR3E5Ed+lepv+Pjj+ZiQGGcdb?=
 =?us-ascii?Q?8OoWX1pvEQkULym71T1RHnZ5ORJdWBzIbxVY/tTuBdb5J3KnFcZxkmFAz7Ay?=
 =?us-ascii?Q?9z+E3gO4aAJfz7+j5sVrOxLoJFVDInZKcpUiXcgauClMPrklaPyqFJRFHHfT?=
 =?us-ascii?Q?ILDuVs+HcDxcUR6QiyZteu8uo23rxG4wtna+Fv6VLLUfnSnGksaNhmO0iMSx?=
 =?us-ascii?Q?TqkXwUu9xKDz1xdn1IpOpvSEfm6YsOdJDnzJyVTkPsMtkQLvZQV1+fJHBtfb?=
 =?us-ascii?Q?03njFqMMeeYDctoEQcxncQKFFaR17Wz+YowBMH8s4zJn4mHQanS0CiXNUei1?=
 =?us-ascii?Q?kkYySPecHUhkz7OKk5hRV+T8cu5EDQAODiHbGpWuD8FBW0ihXaH3KGc6Ec9E?=
 =?us-ascii?Q?9y+McCfWzFjDQBNIBPYhfsSWxUVFSX4/I5NnNg6lw97+fztdLgeF0HeSEjls?=
 =?us-ascii?Q?gXOxKyIAaF8+u8UxYXn6hufnIhFY8BPtMQILPgf9dwxI5+t0ydZHgX7V+PPN?=
 =?us-ascii?Q?qsyuMTxwcJzCC0WeU5DMSjuA2Lr8rIjRmlypxae1XdRAaS4rWqB5mQ1cod7a?=
 =?us-ascii?Q?lhZzqoVmmUzToa90rQ2Vhub1brQU676XjnisaeuKFCLnP2ZXaxv9QDR7+XpI?=
 =?us-ascii?Q?K1yj65xKpnb6jwMyYrxtpcxnqtonQ+D2TAZcNE/e2R0U6W1i3CmeIXsp0Izm?=
 =?us-ascii?Q?N1cYHh7NJspHS0lWx4+g4ThgiovAH7QSZ+Kv59rGJ6H2zIGG3X2ZSrFwAWDd?=
 =?us-ascii?Q?CFRWHyTNklP9nrjA/VYCjTDX2+72RJCnIY5B2HgK2zuyzbrPL3o0ufI1XlxH?=
 =?us-ascii?Q?0aoR+hVAMe7r8Q0K1Fm+HMtoWooxhZP8ZzV50x7ixrMU8WnhYh8PSqSg/tEL?=
 =?us-ascii?Q?fz288O6Ll6SiwFQ5UheF3EJ8FRRAucYqgsPNelLr40cOUL5vnZ5K00KrJB8B?=
 =?us-ascii?Q?q5lejXxkIeFCWnQkQAcNi2Iw5Tdq6aruGK6PdBQ0K7iGw3dVxdd9fGj9XpMi?=
 =?us-ascii?Q?j0fQi1+LPe/5LE2EoQmKPYaVVoF+sGjiUdbmQcK98q6J3XfIEo5rV7G2Tnfg?=
 =?us-ascii?Q?a7S3y29+MaG1sf7Nk7BMW5nsLplEuo9iP6MJCliCTUo9dme/1PAq3ag0KyGR?=
 =?us-ascii?Q?4Wsy9945vCC2TS4jglbbWy1NbgtkxO5rICek9YiS+xva/Hv7zc/m8/a2OEBv?=
 =?us-ascii?Q?EMZGDG+++Zgq/NjhshEH7hCyhLKLBKoRhXgzQRePUJlR+aNSn6JEcXY/Ld15?=
 =?us-ascii?Q?EOJfb0dzkyZtxRjVnPIgKK7OFcWe6/zSklUgb46mjzOkUV8r38zuaZ75ereS?=
 =?us-ascii?Q?sf0DmEqN7Cp18m6EAh2DtBBxrd8zAGC98l10jAR8y/J7hfHGHwQ2WTXbk+EU?=
 =?us-ascii?Q?gKnpDQJjLrObEDriGv8MtbpUDKCaxUAw0hnwTWfJSEIhSnP7rHeKCDETotMR?=
 =?us-ascii?Q?GX4QrpDJhIMzDDNQ/Bor0eLHj6JaoyxUvnWDruSlUETzVFjggnMn6a6mj8YC?=
 =?us-ascii?Q?AAh6wo3DyHIqFmm66EO35StZTWFK/1uz4LE0vzAuziHydfYmMf25I7FBwB/o?=
 =?us-ascii?Q?xBGl0BQf+eVPnW/gm1JZmXW8xX3a59A9IlQn6x7cxeWHcYy0Y6HL?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4adc84a2-5839-4ec7-0863-08df64c31dd1
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:15:29.3025
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/W9YMj6cXW3Kn6e7x/+fgPHDqZ8Br3Fjrnre/hBSI0/zcAdPKTDQ4ZNlD2WffNWEHAHRnjy4NNwbe/svuekWvWkgmY4KYaozfAcklmqNyA5O2d30E6X8QqqR8tyk+bj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12840
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 28 Dec 2026 09:15:35 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25496

Hi Pavel,
Thanks for your comments.

On Wed, Dec 23, 2026 at 10:09:32PM +0100, Pavel Machek wrote:
> Hi!
> 
> > This series backports the conversion of the RZ/G2L CRU driver to
> > v4l2_fill_pixfmt_aligned() to linux-6.1.y-cip, along with the related
> > v4l2-common updates.
> 
> Ok, so this is quite a lot of changes, and a lot of it is generic
> code. It does not look bad.
> 
> But at the end, Renesas specific changes say "no functional
> change". So... why apply this? It is a nice cleanup, but it changes
> generic code. Do you have more series depending on this?

On linux upstream we solved the following [1]:

"Dear All,

While testing ov5645 + RZ/G3E we found out that the UYVY8_2X8/2592x1944
is broken. The issue is that the CRU DMA engine requires the line stride
to be a multiple of 128 bytes (RZG2L_CRU_STRIDE_ALIGN). v4l2_fill_pixfmt()
sets bytesperline as width * bytes_per_pixel with no alignment, so for
widths whose natural stride is not 128-byte aligned the hardware silently
rounds up, causing a mismatch that produces visible horizontal banding in
the captured image.

Tested using:

media-ctl -d /dev/media0 --set-v4l2 '"ov5645 0-003c":0[fmt:UYVY8_2X8/2592x1944 field:none]'
media-ctl -d /dev/media0 --set-v4l2 '"csi-16000400.csi2":0[fmt:UYVY8_2X8/2592x1944]'
media-ctl -d /dev/media0 --set-v4l2 '"cru-ip-16000000.video":0[fmt:UYVY8_2X8/2592x1944]'

v4l2-ctl -d /dev/video0 --verbose --set-fmt-video=width=2592,height=1944,pixelformat=UYVY --stream-mmap --stream-count=100 --stream-to=./frame.raw
gst-launch-1.0 v4l2src device=/dev/video0 blocksize=76800 io-mode=dmabuf
num-buffers=200 ! video/x-raw,format=UYVY,width=2592,height=1944 !
videoconvert ! queue ! waylandsink sync=false"

I'm seeing the same [1] issue on linux-6.12.y-cip.
While at it I've backported also the linux-6.1.y-cip part.


The backporting series contains the fixes series: [1]
+ dependencies.

Please correct me if I'm missing somenthing.
Thank you.

[1] https://lore.kernel.org/all/20260819102812.2592880-1-tommaso.merciai.xr@bp.renesas.com/

Kind regards,
Tommaso

> 
> >  .../platform/renesas/rzg2l-cru/rzg2l-core.c   |   3 +-
> >  .../platform/renesas/rzg2l-cru/rzg2l-cru.h    |   4 +-
> >  .../platform/renesas/rzg2l-cru/rzg2l-ip.c     |   5 -
> >  .../platform/renesas/rzg2l-cru/rzg2l-video.c  |  16 +-
> 
> 30 lines saved in your code.
> 
> >  drivers/media/v4l2-core/v4l2-common.c         | 254 ++++++++++--------
> >  include/media/v4l2-common.h                   |  79 +++++-
> 
> 100+ lines added in generic code. Needs better justification :-).
> 
> Best regards,
> 							Pavel


