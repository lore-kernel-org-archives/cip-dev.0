Received: from TYPPR03CU001.outbound.protection.outlook.com (TYPPR03CU001.outbound.protection.outlook.com [52.101.126.70])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1312.1796449166216104703
 for <cip-dev@lists.cip-project.org>;
 Fri, 04 Dec 2026 21:39:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=qW+Qqw/Y;
 spf=pass (domain: siemens.com, ip: 52.101.126.70, mailfrom: badrikesh.prusty@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NpKY0FS3KoFSDW52nevG4CDdwWP1+oyP8+VUj/+HKhrih/4B0s2FfRIWBHTVYWUWX7SVJZT9ey6/QGiWCHZJG9s/dkaqomD9IGTaLg/cDix8mL7Q4juQNWGAmRu457mB0DTzq0GnZ9FY38g5YiheDCjLP3PNHo79nYHu5vT7pgbl8c6kzl5L2z+/piCBhKGVGIgM+Ab+SgxNejLXFdwoMJCTh7kQuGxwQ8XWGFaprhLjXXfYfIFbzTLkcAglnyD3wnTUWH7+K+AOk6he5FbFe8sCnsbCOyQPdWzSRBx7ujEyHVhtnywOl9lZyChMAz9QM4RlBg762o971burtV6GJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j0nEFFFh4aEF0lNTx3QbpIEW4C6VeRMyUy5ftXCJcmA=;
 b=I+39LcXb35xEDKAsweXsvLrVouTheUNc5i/rfm7YptChTpdjianVF69jwdzkoLx7IN1li49Hts4oXK1G5+xXeF8D1bXKcnzF3ZbXPKLaMXtNIRV+5lXS/pRR8vsY74sFCN7YDR7duzrRsFnMkHq0RalMcjWqX34wbwavZTuBXbBwAXWHE7/lveOSC4m+6BXg/zxBCvjpialUSJ4B8JEpZAv2uq+drPQj+fz/LRLnVsKHS0R431gqknKp6S1G5TrzNosGLVSv2xZQ7Kq+gcZs+zCnJWJ5lJjSflu+lkRkBwEiL5pirEvUFVil2C1fhztrQWps/88LyxpxkJnJBTjbcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j0nEFFFh4aEF0lNTx3QbpIEW4C6VeRMyUy5ftXCJcmA=;
 b=qW+Qqw/YGBX85EOE1LlfeGmaM4Z31R3wgB9Gb5vO8SAuUaPc7yjUBBQdkro8T9as2EvFR0ux1Wm6+w0FTV25VdJxVIqUyAxAzO0KEboFHISkkSy0ORUvF++PXi5YNhrTiSLMlLKeIk6lmiEgcSAi2/J2lWxwZ2XcZRfyQ3XBF5tY4js+uRdZ5L/ARItjNNgrsCDRqxHeBAgiiZpzysS4tKTH/Ekax/lMgio60x2gHlWR128x+WvZLnFl+TtZ9NXT+uFDW5IU1Dnn/Ik5yDuu0thooFDgdgnni7bfhfvJActs38U3soYPp+nvJhB9a5IexiTNPBkmMdjDTTLUyOyJ4Q==
Received: from JH0PR06MB6656.apcprd06.prod.outlook.com (2603:1096:990:2f::7)
 by SEYPR06MB6154.apcprd06.prod.outlook.com with HTTP via P2P; Sat, 5 Dec 2026
 05:39:17 +0000
Received: from JH0PR06MB6656.apcprd06.prod.outlook.com
 ([fe80::6009:8c68:86fa:d195]) by JH0PR06MB6656.apcprd06.prod.outlook.com
 ([fe80::6009:8c68:86fa:d195%5]) with mapi id 15.21.0709.005; Sat, 5 Dec 2026
 05:39:17 +0000
From: "Prusty, Badrikesh" <badrikesh.prusty@siemens.com>
To: "Kiszka, Jan" <jan.kiszka@siemens.com>, cip-dev
	<cip-dev@lists.cip-project.org>
Subject: Re: [isar-cip-core][PATCH] scripts/update-linux-cip: Improve version
 sorting
Thread-Topic: [isar-cip-core][PATCH] scripts/update-linux-cip: Improve version
 sorting
Thread-Index: AQHdg/jFTpSaDR/VmkyL0vXPIHCpRbdN3Ynr
Date: Sat, 5 Dec 2026 05:39:16 +0000
Message-ID: <JH0PR06MB6656E62A838C3E8A7481127491492@JH0PR06MB6656.apcprd06.prod.outlook.com>
References: <2b34a48c-5f3b-4bb1-9a4e-c00727b54b54@siemens.com>
In-Reply-To: <2b34a48c-5f3b-4bb1-9a4e-c00727b54b54@siemens.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Enabled=True;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SiteId=38ae3bcd-9579-4fd4-adda-b42e1495d55a;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_SetDate=2026-12-05T05:39:16.059Z;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Name=C1
 -
 Restricted;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_ContentBits=1;MSIP_Label_9d258917-277f-42cd-a3cd-14c4e9ee58bc_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: JH0PR06MB6656:EE_|SEYPR06MB6154:EE_
x-ms-publictraffictype: Email
client-request-id: c05bc820-d1fd-4281-b4ae-413b5db11572
request-id: 4ad17dc4-21ec-4a08-4399-08df52921a4b
x-ms-office365-filtering-correlation-id: 4ad17dc4-21ec-4a08-4399-08df52921a4b
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|5023799004|11063799006|18002099003|22082099003|55112099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: 2vObwor3Dt29KNE26pjoSOmcU1o4cS9g9Xy6qgWXoRspkoGqtGcRmBueYK405VuxR3+qtH5FNwmN3NXGN9jCtdZ7k2ZVanTtNc3q9kWimxmUnKsn65+vz9rXcwXLQhc69QZXQEYC7ADpjc9MKLwYVNMajhmYw9CVTSMdYLj56oNpVJq+xQjnNt1LlxkkMqdsvmknQdS8sKmULNr4KcxOlbgT2dtgapf90Ulgtg76A2QxgWvhjO7O1mLcW5sernEZj74E6sTC7P5Ye055MSfhF/mNjOPhUdguz8OyizEk3ecv1xKSpa3zDc3qb3p9/AzOKHuTO1DxFv+E6Vv3eji2PM13Dt5bHF0s5sbMGjnTY5FBAQZGlBbcXvs3Jee8WZnlHAIfSfioVkaELeBwVi/MYIRBaQ+TZoVOR7qjijj7jT+ktvCppvzX8gQAN9C0ocuvyhpI5js0a54ryjEPioyLSqE38X3WhIoFxdmQUgo1FPTIM41136U8KsBt+T2AE8sOdqodNLRqs59t7KdSfG4hw4BKy8m3h3/dVSvqHViBG0YfcfCvGS+4amuJWqkdD5JzcgW6ILMh8Uy0yWmrDYE1KdcmFYTnNkq56Aozdo426ZUT8P/1uLGW/mjd2LPgT9s+jq2X3NI4iaHZkfhO3zH6heep4jtFMbxGxvsm7WTgL9xVbnqOREWl3K+iIhvfuRKuPajOUiC3AOfOhuyZcJCBYH5VATC3H1U7Y15qYtrE22c=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(5023799004)(11063799006)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?tX9tv5hzm4elbuHfQ8Uf9dJXoOP6V+dfLD+IUYKkUGb44DVEp+D75eiIoI?=
 =?iso-8859-1?Q?loD8+NSZnecV2veQ/phkcotYyORB/RrfDxqBjOSIN7kHiB51QHuFYLZ8nY?=
 =?iso-8859-1?Q?uZ7A9PmgyzLQA5gvA8pY3b60DP+o/ZFDZ6P4oRzz5Wru5UarCSD6BOBSrH?=
 =?iso-8859-1?Q?SDBxZhOiDa3/ImxvMUDDIg/ERXETy97PlsQr98sI5cN/jQkFodDxnF0GVc?=
 =?iso-8859-1?Q?3YXkYHQKxDV5vROLROc0/tSUY2xK/ocfq1dXoPk46yWl6shtasFXeQAVWX?=
 =?iso-8859-1?Q?yE55rZlkls36Fpi3u7eNVECQX3L7gW7kCZLdTPfVh/ff+V8VVUad2JF8ia?=
 =?iso-8859-1?Q?EgVj/oKLqO+sF2lFXL/CB9HbVz2p8NGcfsa+vZrJMwRAXsksHlRX7K2pS0?=
 =?iso-8859-1?Q?dOzN/KT6SiQFNA4SwMyI9p65kZ0JPFkbfA7hmXPrM9sGs3R0uqe/nBMiaJ?=
 =?iso-8859-1?Q?89cNy3Fxgdj3ofjsMeMHDUB+HJkbyKhCvtIAv0inGFXweU6pJp4dlbygqf?=
 =?iso-8859-1?Q?Qm2f0TjltTdOHQzLcC2LjLeUXc4aJTEJppxlf7dx+fM7o6588wYGMO/kqt?=
 =?iso-8859-1?Q?DC/Y2jcsw6sbsyUZxF69uK20AOCRZpYni1AGAnWP0zZPnwzpkclfbZG0Mb?=
 =?iso-8859-1?Q?dmiTIgdqqg4OF9X6qQmTEvBTYE5olqRe23EMXgkmCmzXJP5jzZiVzvYrST?=
 =?iso-8859-1?Q?lv3IV7jI4Mg7iJdcf1GAqwd/QYx5G9G6dvljtg/lhrmeDsU30cXwY6J7u5?=
 =?iso-8859-1?Q?omUj+q+GVCxcEAXKEw49fB99/LSZVRuM1xyLHJ9tqSbP01ajGKS1pfAAQ6?=
 =?iso-8859-1?Q?BJsaA4rHI8gZCX+im7tM9zfQecjjfLxW271qgyjoirS47QSOvOsouxb8LX?=
 =?iso-8859-1?Q?KzAAkMSGhFwR4Tej8oo1nBhovcvWIGs8kExwaONKqAxbPvKG8QQDBIFw3N?=
 =?iso-8859-1?Q?NHXPHwpJGujpWJpCrxwYFPSnjyuCWTEy3jn20wsVgKno50tX2xO05MfNAV?=
 =?iso-8859-1?Q?tu1Ahbcjflj2Lf96K8lviqa9vyCWghPBNBD9FSeiYdxD3B/pncacDkv9mv?=
 =?iso-8859-1?Q?yia+PbGIuAJiszPO3VKJ5WfURt8BoTfv87ZhTkUsPNY5uLBH5iurRZpcE/?=
 =?iso-8859-1?Q?SpoyOs5oB8UCzPwFGUZDQ2/hIT18loqLGt+Gyjg2pXBBv+AmXdj6hxh6gu?=
 =?iso-8859-1?Q?SiN1MIXzSa8FicNpoCLgTydLoXtFA7ioVathCtP6s/wUo9C5tsLdlew7ce?=
 =?iso-8859-1?Q?2sHOxFyukyjovRcgRh4KxH+opgcVJxk/FrQOpPg8uDZ93Yl0aTAcHE/LfQ?=
 =?iso-8859-1?Q?qtHGkgvpwkg78eImU26c8+CUg6ZgdJlmkZVmyVzJfVt7bVCUeP/SMFSiZ2?=
 =?iso-8859-1?Q?NMDUYJv2S98+R56N1WWh5w4GK6pE4DhTdF03dNj8kIbhwcUjbNjEr/n4YK?=
 =?iso-8859-1?Q?jIEG+zHPZkN/W2v+p6TPBVkADO60FU1HtPEj/j2J/uFslfFDIfXSIe23cP?=
 =?iso-8859-1?Q?v0H1Q+5VFMJUSlKOoJEoUf+zUkWfy2fx91+9PuGDAFF2M8kZoD37xzONkl?=
 =?iso-8859-1?Q?Rvga9Q0mQIgoDgcK4ndYACSWByZeH9ytEeqiltI7dt/pV28f9ZDKxoh7rG?=
 =?iso-8859-1?Q?NrS0Qhd45robjdSf2v9+2yrX/Apknt4rcKOf4xfFoNVk6Lzxo3D9o5omWj?=
 =?iso-8859-1?Q?1J2Y0sTuwPfxLYvtF4fnfhC767Vn3JRHwbDQo78NHtcZ5hwN60pk4E5Inc?=
 =?iso-8859-1?Q?yM1sHhNE5kAVxQj14SFxd+EeIVgPmNFIfAf9B38VnTQKIMBRvaGMZkG3Wj?=
 =?iso-8859-1?Q?LXWgsr/2xBqh8hBdZkeUKXwmUo3E/18=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0PR06MB6656.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ad17dc4-21ec-4a08-4399-08df52921a4b
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 05:39:16.9641
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rhG65wdZBndLjiJkGcFUFS7oF4fozHeZuqTe7s6eQsSZfRdZlVMftDmKj94OR1BYmIEhBLEO9tSdsLjFk5r/fTMxujcW7SOAm78u99XlzMQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB6154
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Sat, 05 Dec 2026 05:39:35 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25311

Hi,=0A=
=0A=
Thanks for addressing this and sending the patch.=0A=
=0A=
Badrikesh=0A=
=0A=
________________________________________=0A=
From: Kiszka, Jan (FT RPD CPC) <jan.kiszka@siemens.com>=0A=
Sent: Friday, December 04, 2026 19:37=0A=
To: cip-dev <cip-dev@lists.cip-project.org>=0A=
Cc: Prusty, Badrikesh (FT FDS CES LX PBU 2) <badrikesh.prusty@siemens.com>=
=0A=
Subject: [isar-cip-core][PATCH] scripts/update-linux-cip: Improve version s=
orting=0A=
=0A=
=0A=
From: Jan Kiszka <jan.kiszka@siemens.com>=0A=
=0A=
Sort the complete archive name by version so that the bogus=0A=
v6.12.118-cip136 release is not winning over actual newer release.=0A=
=0A=
Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>=0A=
---=0A=
=A0scripts/update-linux-cip.sh | 4 ++--=0A=
=A01 file changed, 2 insertions(+), 2 deletions(-)=0A=
=0A=
diff --git a/scripts/update-linux-cip.sh b/scripts/update-linux-cip.sh=0A=
index 5ceb7c69..71868daf 100755=0A=
--- a/scripts/update-linux-cip.sh=0A=
+++ b/scripts/update-linux-cip.sh=0A=
@@ -38,7 +38,7 @@ for MAJOR_VERSION in 4.4 4.19 5.10 6.1 6.12; do=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 exit 1=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 fi=0A=
=A0=0A=
-=A0=A0=A0=A0=A0=A0 LAST_ENTRY=3D$(grep "cip[0-9]\+\.tar\.xz" sha256sums.as=
c | sort -t p -k 3n | tail -1)=0A=
+=A0=A0=A0=A0=A0=A0 LAST_ENTRY=3D$(grep "cip[0-9]\+\.tar\.xz" sha256sums.as=
c | sort -k 2 -V | tail -1)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 VERSION=3D${LAST_ENTRY/*linux-cip-/}=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 VERSION=3D${VERSION/.tar.xz/}=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 RECIPE_FILE=3Dlinux-cip_${VERSION}.bb=0A=
@@ -56,7 +56,7 @@ for MAJOR_VERSION in 4.4 4.19 5.10 6.1 6.12; do=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 fi=0A=
=A0=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 if [ "${MAJOR_VERSION}" !=3D "6.12" ]; then=0A=
-=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 LAST_ENTRY=3D$(grep "rt[0-9]\+\=
.tar\.xz" sha256sums.asc | sort -t p -k 3n | tail -1)=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 LAST_ENTRY=3D$(grep "rt[0-9]\+\=
.tar\.xz" sha256sums.asc | sort -k 2 -V | tail -1)=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 VERSION=3D${LAST_ENTRY/*li=
nux-cip-/}=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 VERSION=3D${VERSION/.tar.x=
z/}=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 RECIPE_FILE=3Dlinux-cip-rt=
_${VERSION}.bb=0A=
-- =0A=
2.47.3=0A=
=0A=
=0A=
