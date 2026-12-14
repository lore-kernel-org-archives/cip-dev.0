Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75852.1797257595919732767
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 06:13:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=KVtJlONo;
 spf=pass (domain: siemens.com, ip: 40.107.159.46, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pdZWfpS/I2V379rq3gJLQVX+QglJRRztoMwuRTEFy4LEqERaYfT1+5e/VxDruONr4a+TzAqVNf8K0S06ESUaSohqzKfJb1DP2Iujx5WfHdtZy2WVbK1Hw7uEtBTWrdm7eRdffoweCjwT9XljxSpv3qXhka9hK9im0lvoTR3OPUIXy/EUSpT4pPNNctI6Ebe1brX21e0JE4jEWjVe/fsLosDeGyuPeEIH/+acnvlbbhoacznGb8yRbMjQiIAS7W9W5rEteZFm+Pj6T/ldSNLK3U06V8vQwF/j/Ho+s5TqoeeoCwHtFcPqgWFRkNbqdzv1+udTud9SDFXaTYUQXWWpMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ohvxGvY2VJifSeEThUKyZjtZ0eA636moSHK8ziJBJ30=;
 b=TbVhqYRCfIwZ8tYkozclRFAQLQPpfO9P0MQ8S/oJp2pmOOW4zmQM9ptwURm9c/vNKY30k3LwR7i24yr74MzMQLG7X0peqw17ddY5PfGsNLdpiMgFyCdlZniJ6KLo4YPvxaL+t6V98l1G7u7Qv8Hr6ljbltVbU21CoplyXjnVsjaZDgWlYSH/teAbZ/ZeRMCRGeYwxz7yExfu3nq6XS+9uNknlorLTGhmbCv4p22TRs1qj4PDtpWjBjOzx04Z0XcrIf7WbaPGBuDSitFUuU/yhoyVofYvDffSC27gwSxG8YgoHkZj1ItxzzYntXo1xKg7BW6BQpD6Iz4sWba5NwntjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ohvxGvY2VJifSeEThUKyZjtZ0eA636moSHK8ziJBJ30=;
 b=KVtJlONoftlIWh6hZOJ2umYL9DjWjcDTZVkjC+IAJb2JMqRDs+zVGkpx+Nf1O0AKCm27Khw//hKukqNxdBuNoLNtQ2lP5Cs3niuZOfcV40nVcBWz5v1jYSPqtLjnuopH9jdJ0tiSNsogcgRZ0ng+FmL62tpKGywSGo7lA4bJVG76BGu1Wte/60XzxM27+AknckRAI3vMiyKiq9EPNEDhq7XmqMhAavs14kWswx3ZW2qPFc7fTGEvTxA8Qbr5Xf0P21A6PgIWPbIAWfP6g8glqaixeS9GONs9hg5kN0ClFqW8EGK9LxJG/7jyicvkJxHwGWxwX13BUr2JoVMhT1ajvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17f::18)
 by AMCPR10MB992169.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec
 2026 14:13:11 +0000
Received: from AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914]) by AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::5511:7126:a2d7:f914%5]) with mapi id 15.21.0731.004; Mon, 14 Dec 2026
 14:13:10 +0000
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	chris.paterson2@renesas.com,
	nobuhiro.iwamatsu.x90@mail.toshiba
Subject: [cip-dev][isar-cip-core][PATCH v3 5/9] scripts/Dockerfile.lavacli: add Jinja2 and YAML
Date: Mon, 14 Dec 2026 15:12:42 +0100
Message-ID: <20261214141246.1443907-6-quirin.gylstorff@siemens.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
References: <20261214141246.1443907-1-quirin.gylstorff@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0139.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::19) To AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:208:17f::18)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR10MB3172:EE_|AMCPR10MB992169:EE_
X-MS-PublicTrafficType: Email
client-request-id: aba8cc5b-2a3a-4bf2-b539-3beb2f82a168
request-id: 5721f079-ffba-4df3-9edc-08df59ec5b7c
X-MS-Office365-Filtering-Correlation-Id: 5721f079-ffba-4df3-9edc-08df59ec5b7c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|10067099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261026135527099003|261026130827099003|261022113327099003|261021130227099003|261028144727099003|261021133027099003|261022105027099003|261021135927099003|261021123027099003|261022115727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: gKBH/fVeyHlQ5cLS4b9zw3xIF/kTHrNKYe5NYsL4k2b/gf1g95vYZp9uEC/97VUWdqmn00q4Zt8md+a5vdpNKz47ePxJQ8KotQPyh98VEm1+s9HpU+fZX6hPEMMjgrzjXJdQ+aTpz/FN2rwCBcsO6ZY1lJPt8Uu8YZWvz3no17myLvONF81WYKx75aMpZ6OiJz5B+bee+rVqMUXfIK3P+/8CQ6itvlZ0Dj2AGdTu1mmi1JaVRfgi6azr/mxz71b8RrmvaaoojhkA40fq/Y8S5+z5bprWuG46ovShYgfN0WiZMSqXknntJcJwwKJUPkS4zsP8PtCx4SCV61cgICBV192j1TnHic/eIEQF21QCLp5b/2ksMEO6EQgdJjEfReNc9/HVpcqH7ROQ4LDFOHag2Ql/RmSZzgTk67npeyY5bz/3Ag9fJGVIUaFPZqfyZFPxrrOHOnzWLcx4h5iVeT9s93Qxwon7XvV/UrbQUH8Swot5wB17t5XKrbvSTGMC6/19Fep4QVLoWlq260ww4ccRxMvPc5zqJLO91Oq+oCG3v0fgzDaQTs0y0cd3WjkSclpnbhl1CZ4VE2NNWHc56cS8PfOgBKzfW5J1QVyREK9Z+MN8gv4q25rg3iv6+wC4INbnRyYpMMdzEpLZOhMMiJeoCJN4nTTBzyWwe0SpZII8k+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022113327099003)(261021130227099003)(261028144727099003)(261021133027099003)(261022105027099003)(261021135927099003)(261021123027099003)(261022115727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YRbtRsJlSMyy1Vwcczryc8ZQ4N7U1amu+TdRgkpDAKaCgMPLHIGZG4lvTtnT?=
 =?us-ascii?Q?3NqKsoJZATalkUZpqIzlCE3FDNnZpt5toueF7TPsqep2N09nGo9YES2zi0IG?=
 =?us-ascii?Q?jCjyPcE8eG+Zuv8Q5JxEIuR7gR1VxAA65diq3dHOUr2WE3JcbMHFcxAKsYpx?=
 =?us-ascii?Q?Xf2SpTtap4dz1OEU6naTAFXBVc1cTxBw5QGE966iIUibu7hneBhWYtZYOcl9?=
 =?us-ascii?Q?/AHcJzSlnVFj493Ukhe6uajQOg2vDvs1Zxip87u1PY2OVVcZPPU3z/Eted78?=
 =?us-ascii?Q?MDgSHt1bP1BScJYNXg0juuQ8bn57a3eFfC2SqIG9r29W5mMaQ8mSCmVjnFQa?=
 =?us-ascii?Q?WJFuYZAq4Iz3wGgG2oqdq61YxVROF56t8uWcCK/qgOBB8lrIHdcZDqIltD2B?=
 =?us-ascii?Q?XZJFkBlKN3I/bCLISmKxiQ0/rNZJdz1XAZjc7ukAqx/Yy6ag5COMs3MdrXQm?=
 =?us-ascii?Q?iTBe2atw2vg2gswTMl0EQ/IXxE2/xWqv9VOl4j1ixHGaOe4swTz8yIx99Vuv?=
 =?us-ascii?Q?H127mjSJ381EMx5jFzG1WesZVrCpuC71eERkF6ua6cH14ScaQ1XpoDv98XDZ?=
 =?us-ascii?Q?DbhR84HCzTRphkRKm4HMQ1WfFKH3dEDzYb19ytr2zrZpsOaI2MXqHwhOwQsA?=
 =?us-ascii?Q?1Yr6S5J5cpiJAO2SPYt34rXAlV1VBnzuyDhzvO+f6sBsHLmTmzeTCUafEuhi?=
 =?us-ascii?Q?Nj2obgQTVVFCL6zt1iyC5HpykfXu4gdFo5KsjiPfJPGaiVSyno3KLKA7npW1?=
 =?us-ascii?Q?fTfiT1/UCf9DtYr9NFTwMxP/7jCTlrO92dMHvlIFNWq+6bxkk9SYW5BUh5GZ?=
 =?us-ascii?Q?YqB2i5LRR83iJKpBVVptMq0LXUzDjBEIhQ2QB0/gqnF8g5m2gEdj7ApVcMkN?=
 =?us-ascii?Q?hixMWnPQv6sj/dckZKc8slb/MSKIJfkvftcXIO6eTL2nEEyd/38MuodRBNS4?=
 =?us-ascii?Q?HD6EIoqM6UxWu0dlL/2sY0vUbL669qsxKWHqI1ScsVIJN3g42kKmbYUOx7b3?=
 =?us-ascii?Q?w01dZGEqIsGbi8vbV1ixvp/nOBAvkZUZMznXZOBj+SK977WKR07b98Uc4peM?=
 =?us-ascii?Q?25sNK30Ozet+XyXWxikXCkcHk6py/lciMdaZL81wliL1QcG1Fr4lDs7G/h8C?=
 =?us-ascii?Q?9BcSPRPzqySDDV1W9qmU0XjYAommc8aYv1un6ztFAzDNiX+535qVrW8C/p6O?=
 =?us-ascii?Q?/qD2MblBpK8g3G/e6d7Biz+9vzphVG7REiBzdxVyk9QO8dnHyFjqG7Hw6TQo?=
 =?us-ascii?Q?DQQnbeTv5WQFHPjDkLCnwRr7d8dcS7GXvW1g43Ck7P+9ch4xeQvxUtZZ4Bzb?=
 =?us-ascii?Q?h2ej4TQEwGMMc6ngNQYA1Fq9uX0nVnylwGzyaSxW2H1yLz16+CBcg9M+GjcP?=
 =?us-ascii?Q?CZZTq+Jx2BgNk7lgyHafU1ifHfxu16xhMM54nmKx1H08dAc19/BOj05d307B?=
 =?us-ascii?Q?O36u25pPdEpB4VmZTitK7i4n3RIGLzIQKcJuuX4DbduFfsicwnqy97oyifkQ?=
 =?us-ascii?Q?sVHQ3jLjUvMn1OV6bwbc2rW/hglSzxTkX+X1VGtZ5QkTi8kcM3y39V9n4fVE?=
 =?us-ascii?Q?TxIG7Pl/LVR6kmdbcejV+pll+tfulBXuPDSmOHtUJX4x4gC/VXbXSn/E7MjE?=
 =?us-ascii?Q?4Za6uSkTSGCnMZf/pTRsLNd55xqCx50+y+S+e9bwOeWexrjOP6LYMywc58Lx?=
 =?us-ascii?Q?Fh0wOLiqsZT5Ws0Kou7cGlCnOeiOYtcb0f1TwNDVolW03qeeGYHYC5l4b6et?=
 =?us-ascii?Q?II6i1H632jcea5VmcHsOImdatrM8sYk=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5721f079-ffba-4df3-9edc-08df59ec5b7c
X-MS-Exchange-CrossTenant-AuthSource: AM0PR10MB3172.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:12:59.4151
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hjo/EGtaEwgYzPtNV/TF7lqAFgRLnj7L9qenttUDGZGqijzGRdNgN+HxGKRzHPidp5QI88UP6vEfvDxaF0DYFPsGK0UyJzPFA62HhLXVIRU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR10MB992169
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 14:13:18 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25379
Content-Type: text/plain; charset="utf-8"

The LAVA job generator added by the next commits needs python3-yaml and
python3-jinja2 in the lavacli image.

Rebuild and push the image (see lavacli-container) before submit_lava.sh
uses the generator.

Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
---
 scripts/Dockerfile.lavacli | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/Dockerfile.lavacli b/scripts/Dockerfile.lavacli
index 763ed4dd..9bf03b1f 100644
--- a/scripts/Dockerfile.lavacli
+++ b/scripts/Dockerfile.lavacli
@@ -14,4 +14,4 @@ FROM debian:stable
 ARG DEBIAN_FRONTEND=3Dnoninteractive
=20
 RUN apt-get update && \
-    apt-get install -y --no-install-recommends gettext-base curl xmlstarle=
t lavacli
+    apt-get install -y --no-install-recommends gettext-base python3-yaml p=
ython3-jinja2 curl xmlstarlet lavacli
--=20
2.56.0

