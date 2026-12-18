Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.60])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8480.1797591944341375096
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:05:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@siemens.com header.s=selector2 header.b=wrY9+BAb;
 spf=pass (domain: siemens.com, ip: 52.101.70.60, mailfrom: felix.moessbauer@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RH6SHLQGR7JOO7aseAJAqwkk3bDWWw115BCZIsnC6eQKewBjI93xtsFZGHcFSfVnW79Afxx8PA0jnXlQgj/uRrFEknxinT2vkZiTxnMtIGyGwzPfaqXk9p+4kaI6qWlpHXfPd/HtA8rwMGtQDDFTgvcenUpIfwNtOo7QG0fpGMDdIpVtbRIStnrGrK4Jci664nK/u5abALqn2O4wzN16FFkiO+W7Z3PSNptQv/cfNIW/nb9HVUr0oS1rRw0C6qs7XnfGdVWFyHCNQWc5xKiPv65mWu0yyGXubIPM8b2kzBUetxv9rLqI32QdbrGAX7VBGmwBOfujBcL1v58D6ObL5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c/p7beBFykN7uuLWMgfZOlenyge4Y3SyzcXOI62nwag=;
 b=oU7A9j5AqwdkGSou7JT3CyDEITJB65b2gLPdQw8gMid3iDRPKB32ytcUpu1XO25wXO1L4cYio1+fgnXSCa8dLrl49iuX0bn4uQKVbuZkBjnbiVqXpqjUxfoY+IiX5JopO26Z3vGE2/6XXWD9wzlqZ6bk01kI9lUaN3+YMi7u1KXMpo6yolIZ8vZjkL9/SP6O/kN2AQuza6/Uh4jSjaOCh2ZPqOPd9g9v5rnXQ1Jlv9UwrXtq05F6Vg5Fd5Bw9wAE6TF5QRVh4JJVKu73X/YRJ1Wb1mLDEWGTDo3rGmdC7KcPQ1UttYOTmNYp/lRaU66A5WGe/fmpnZzOG/Azno5ZwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/p7beBFykN7uuLWMgfZOlenyge4Y3SyzcXOI62nwag=;
 b=wrY9+BAb7G+U3q0Yc/S1jtX59W9tFHS7uxiNgKns3YRlMcVK3QlHhaVBqFXBM8/scadYKZeVHvepRo4/ILlS7JnAgQli0o7IXb+lHT88bqkTGepvU4Tne13/id9mwxABdvSamSbQorQqrDl/oSLHSj9x0IQUyAt0ZJ8dgdcMOK/N8rmkaJPAKH3l3V4zu7DadXX4D3DA8M1cu5mD54n7Hx0OR8OgM5659TB3EKf5W+u7OySaI/I3bSdDPSEYNE6Gwi0AJGzr6pBD+b/TLWq9RLemh1iVEuVhRn6ZiuAgAm6jFrrLh7ihcwROUI2y9ad7H+5EstyA9qD+JEbwxC7HvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by VI1PR10MB3246.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 11:05:40 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:05:40 +0000
From: Felix Moessbauer <felix.moessbauer@siemens.com>
To: cip-dev@lists.cip-project.org
CC: jan.kiszka@siemens.com,
	quirin.gylstorff@siemens.com,
	Felix Moessbauer <felix.moessbauer@siemens.com>
Subject: [isar-cip-core][PATCH 2/2] efibootguard: drop dead code originally needed for multiarch
Date: Fri, 18 Dec 2026 12:05:33 +0100
Message-ID: <20261218110533.807704-2-felix.moessbauer@siemens.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218110533.807704-1-felix.moessbauer@siemens.com>
References: <20261218110533.807704-1-felix.moessbauer@siemens.com>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: FR4P281CA0303.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::16) To AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:17e::10)
Return-Path: felix.moessbauer@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR10MB3956:EE_|VI1PR10MB3246:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac085c0a-d2e6-47d8-8409-e8d662624745
request-id: 0746298c-9132-4925-8192-08df5cf6da52
X-MS-Office365-Filtering-Correlation-Id: 0746298c-9132-4925-8192-08df5cf6da52
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|10070799003|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|55112099003|18002099003|22082099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: BhyZ35Pn6Rr8x1kNcrrnDGU/SvayaYk8vfr2E+/C4/wYue8ZCXBv3x1cVmI5wZVYGSDtxpFbVGDBBIsAOhHBy1BtxJ94sPe0d4ZDNjI9NekhJYqQ47hdr5Z2w/TaDxdEftWNGzvQoOLStI3dMjBG4Ade9BZyGLMkVJw+x8ZAdouA/az/BTfcuXg8VYl9ONsEcYoPULOyZveJ2uEzRFIuZZqtsb0PBD5feiTqWVdPZhQr7xTFqVmCqFO6g6Qr574YgJITnmfTI1jE6s/vLPSNDnj1D6Z1f6ZcffPrnII6CdDwgq3Fa8vVN6teJ9ubQakPha+wYSR1AvANCVFOzz/zsmZQ+2rpxgtVTMWYT6QVcMZ55l9uBS2APaYdRoRn9XNc4IY7xsOuBScF7B3+9ZA0mD2EQzjl0P75TCZED7n3zgWkq+7jdL2dEJUpbm6q17YKP0xLmmeyUbZ9g3cSgPAfPzsLpfqaFICFP+FDgYidv2oYA2vQdfEr7VWon4K1iQ/HJTQECYqv8GfwXcyjCv5B3t9JlD5cWwp04mD5sqN10rpi+7QSQXY51mHRSCPKAgR0uScknaxIyZG9DrHE0o7cE/OsrrSM5kxhKQiy0N+R6MGZkO6D4eVFdsvd/l6/4vRphBsMEpNKB8itysLPjbd0Y7Nmc/Gdc+4jo3KYylQ5rqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(55112099003)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dxS0d5Mq2Ff8kPwLmFbjiTPcSSbKRzJJC8roTrLlznwymbq47nvPVPkKUzow?=
 =?us-ascii?Q?ZIJAdhwUZRIoi5S+pHin9IUcnFWKgMZX9oo03PnFABeUxsvH5eoAAOmjbscY?=
 =?us-ascii?Q?7BgoukzUVfJxJUHExygH18HrNtwKjh0cSvpR9VEP0ejx1Zj/DLYLiyu6Rj3a?=
 =?us-ascii?Q?q/TZiwc/X0SSFUhHgRD2KRPTMsPMqFzc2e4LGBRQqN6K1opTnIJ+y8TVT+yB?=
 =?us-ascii?Q?RrAGKOE4zQEQ41RmWgzs1uU+cY/b7GZjDZSF0pbm3idKaVSzKUOZbtaf4DNC?=
 =?us-ascii?Q?OcHHef0AD8WkoBDYnfA+b0NuIc+Zd5cJ+vbB1jomFLX9GUeJfq5BmeyhfK3L?=
 =?us-ascii?Q?QJYTrRnKkuTNKBRnvaZ8z0XOWcfhr6oPEU7iUi2GHyj2koOm69bvq+WFcq/w?=
 =?us-ascii?Q?Raffu0v2stQgjo2Tz2hfQFMpEbinJLblnUxq88lU5LxToWnt38+4rdT2sDuF?=
 =?us-ascii?Q?JJogkS5p9kUh9Y2q89JTg9r3OlpU0Un8DI6v0Lxh/cDZLx4bof7Xa41jlSG6?=
 =?us-ascii?Q?JbSbPDAdOl/vW2p8DLlgQ3ttX8f+9xFiSnAu6uiMLaCD7PmT4jV9eq5/CxFi?=
 =?us-ascii?Q?tlUJZXyqRvhd4ooH9+hinwrytqM6PRmMcn9gEHpjveLhvDMNRgrSRQUe24UM?=
 =?us-ascii?Q?WDlPPKKmEhcarLkcFu9gbLg4O7id5hZTNQI9W6eAO6rohp+ht1h75voH48oU?=
 =?us-ascii?Q?XkZOp0oM5FTI0GitJwl6FGwVR9fnKx/V1p/LhEccBxndaWRbM+hoMmX8aEe3?=
 =?us-ascii?Q?hM02XdL8gHK67b/owj3IGmy6urmf3VJ8zK+W1G92OvfVIvWD3btY0N9RDdAr?=
 =?us-ascii?Q?mcns4fz+9lxHnKCWZthuezWsxLFNWfqe3TR4Xim62Syqy1/LmuOmwewdo7d3?=
 =?us-ascii?Q?5sZE8npDE7qMAtzjuchRJWvcvYgRhBd3v9+yw1BzF2qza6Oz8tl2GsTEyRKo?=
 =?us-ascii?Q?SHuPB4Yri9sDRxVQuaf8A044h6qOW+NzF5j3/8sF2acI6HluTl6+JSTRFo1F?=
 =?us-ascii?Q?Jo0vSm92WtJil2LqEK/HVvWWNEIdpWxJDUf5tW23o+Xcgw5oWQn9MW3Cl7eF?=
 =?us-ascii?Q?BOtp6f4vwfXD88gBLGJEJaVmcF/8PDBsAPdOYf2bn2kBM9UPQoSOpfmNG+H0?=
 =?us-ascii?Q?ESW5dHVz6zpct8Av7Ew2OQJxdteenxtRv47UA+r5kN2cMN1Pcj6ix7F+u0tH?=
 =?us-ascii?Q?QUjojC9RAoaSlJTFOuoPJULSiNlldWGCs93i+umlf6BTp2MXxzu6SXwm+R5t?=
 =?us-ascii?Q?c2dPZHcsTlEl9uI8WnANWGqYTtEfHUkL7rIxjStqXIDlg6rvixVSdfqAAjaP?=
 =?us-ascii?Q?KriVS0tyFvBvRKJHfknFYI2JPZKlSDe9DxKApIgBItrvtBMj72Dc3WDvcbv9?=
 =?us-ascii?Q?QFBTzM5o0I2fGGrokBRXbOGgHSkEzbUliX8ydQXsGT1dbuAlSkPOZgAUxT0U?=
 =?us-ascii?Q?k6SYy9iBW8VINEzgRkqRT9SY41mz+F0fRH8uRAjEBb7YjOXS/ZCBTU8wsDo4?=
 =?us-ascii?Q?S/8FFMEBON3M5lc0Hpoz7Fvg4jwZNeS433SnEtOxd6sINdYXDMYdXqG4uzRl?=
 =?us-ascii?Q?M7+2DeAoblV4UEVtz+gKX1Q/KCscmGxfx2Uqwg1vRTEuMc38wX9c5nJoxpby?=
 =?us-ascii?Q?Xp/E2Pp9+NYu2X9Mo6gjpeO43FkLUID223sugL/V7Q34zU3U1KhIFgPxVNo4?=
 =?us-ascii?Q?W4P4tHxJ3fiMKhViftU9nXukKqCXo1QOtQpfRJOr+NU2EIhDT2BjumynNPZj?=
 =?us-ascii?Q?P4vNC0cJ+kxQKDME8UHW7nFQiPJ0uRSlBc6rx1BlieT+vPJ7CGcLD4nb2+/z?=
X-MS-Exchange-AntiSpam-MessageData-1: FNtiefMDULznejd9N47LDyjuKu6Leec/bwc=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0746298c-9132-4925-8192-08df5cf6da52
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:05:40.5503
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uYyDqOKCeu6iVuI+zZVgIczneC+Fdll2SC0Wl70IVD2BqDOXIar748SLA+KJ6a9PBJY6e6mQgLIKQd1WkQnCdBsfWAWFpDFD22sXqwdiuKk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3246
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:05:51 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25441
Content-Type: text/plain; charset="utf-8"

In f9b879d4 we switched to the upstream debianization. By that, the
manual setting of the DEB_HOST_MULTIARCH variable became obsolete.

We just remove the dead code. No functional change.

Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
---
 recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-=
bsp/efibootguard/efibootguard_0.22-1+cip.bb
index 8c8203f5..83a507b6 100644
--- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
+++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
@@ -10,7 +10,6 @@
 #
=20
 DESCRIPTION =3D "efibootguard boot loader"
-DESCRIPTION_DEV =3D "efibootguard development library"
 HOMEPAGE =3D "https://github.com/siemens/efibootguard"
 LICENSE =3D "GPL-2.0"
 LIC_FILES_CHKSUM =3D "file://${LAYERDIR_isar}/licenses/COPYING.GPLv2;md5=
=3D751419260aa954499f7abaabaa882bbe"
@@ -42,14 +41,6 @@ DEPENDS:buster   =3D "python-shtab"
 DEPENDS:bullseye =3D "python-shtab"
 DEPENDS:bookworm =3D "python-shtab"
=20
-# needed for buster, bullseye could use compat >=3D 13
-python() {
-    arch =3D d.getVar('DISTRO_ARCH')
-    cmd =3D 'dpkg-architecture -a {} -q DEB_HOST_MULTIARCH'.format(arch)
-    with os.popen(cmd) as proc:
-        d.setVar('DEB_HOST_MULTIARCH', proc.read())
-}
-
 do_prepare_build() {
     deb_add_changelog
 }
--=20
2.55.0

