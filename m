Received: from mo-csw.securemx.jp (mo-csw.securemx.jp [210.130.202.134])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34416.1796214317231193805
 for <cip-dev@lists.cip-project.org>;
 Wed, 02 Dec 2026 04:25:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=shivanand.kunijadar.v45@mail.toshiba header.s=key2.smx header.b=gmq1/gzr;
 spf=pass (domain: mail.toshiba, ip: 210.130.202.134, mailfrom: shivanand.kunijadar.v45@mail.toshiba)
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding:MIME-Version;i=shivanand.kunijadar.v45@mail.toshiba
	;s=key2.smx;t=1796214313;x=1797423913;bh=NDOzkwTnoE8rriVhkhYJJEh/SUV1B1bpoT/z
	FH8wapg=;b=gmq1/gzr+8wvNit8gal9+TZQKwQyaozVkuH/puZovbsEDtYJbpqe75tjG6yajVfQ0k
	kyWsNxvQLx8MRhTjCYNWbjB4OqQXUchL1ur0G789nt01NjTH4svkSlmMi6A3plMmH/Wffy63scIig
	JJvsv2oDq1Q7w6aGHq7gZvttfCIK2n1tVmdcME3Kyw1O0Bfsg2VklcjCPubjZfuKqJEmQPOhkR4AX
	Y1RdV6DqYr2uZQmzCvuqych+7dxSnJXgZCCRJXBQAk/uKuf5PKEEeeue7URavrl0MzWOjbRVTbGuB
	zEvb5hbMqwrb47f2PswfCOabPO/GTlCYjCEjX0IgZ9RUA==;
Received: by mo-csw.securemx.jp (mx-mo-csw1800) id 6B2CPDlM1184643; Wed, 2 Dec 2026 21:25:13 +0900
X-Iguazu-Qid: 2yAbufPsjBnQVyK72h
X-Iguazu-QSIG: v=2; s=1; t=1796214312; q=2yAbufPsjBnQVyK72h; m=fCATYCKZTemHK/aYT/MAZcnuL0jW3HWLtnEaxa1O1qo=
Received: from imx2-a.toshiba.co.jp (imx2-a.toshiba.co.jp [106.186.93.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jfcQw5mhlz1xnZ; Wed,  2 Dec 2026 21:25:12 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YaOFEeyecQkKd7R1vZ9+XojwNbq3mTGp/8p/Yo0lls4JWD0d89MPbNEdHYvutpzFG4j+tx5ACaagwtqcIDx0Jn2Y+1lY55XHL+JYu0IE13bljl7cEBt3283eOBYKpKFXtqf/t/bSy8GaChxphIpzfWFZWpYtEKiiv2dk3+bJVSYsnZRnXtolibjdTofqk8kB2rrAsl51Hkn9MDjlQYT8oeIAVtRC5pmfucZFHSs+/DcNOP43xyB5EegkmPYvS6VnalaU6AqESOy1qlaMfwLscL0Xq1OZnzhK+Iyn8kW+s/O+8XeDhN8bNRJ8dvEP6L4ShCPbAKr8T+f7zTUdxB8Jmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t56KXg71Xev9028OGThMG1KtrBUbJU6rGIaIqnrcCcE=;
 b=nUF5z0ML2ZXN7KKPJpX0FWnTI4Zf3RVAy6By8DRzYRmf8ya1Mc1st8fUagU7d7iVVQ/K95v1FXNKIfYXNFPAy45i+PtOf37PmcBCDzfRv1fz7mQHIKwdwX8UBWLhtZ2zegcUl+t1es9YbyIxHLhbxZ6pxYqITPpwWTUmFaF/DqvFaJ0Uc29UpTANNbwyyFoljZupF9u4+m+QBy0FIQ4CmhEZMx7+RON51yYeGYc5nt6IY5U1UhSJjvTtgZBcCJZ0+zv/E8B2AGR/8lQFaYUZW6lalkNEDC+ZrSx27QlFWb81x3DfDfWOWcb+pru8214Vr30CwGQPZS3AZ0IKZ3a1pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <shivanand.kunijadar.v45@mail.toshiba>
To: <cip-dev@lists.cip-project.org>, <jan.kiszka@siemens.com>
CC: <kumar.dinesh.h95@mail.toshiba>, <kazuhiro.hayashi.f74@mail.toshiba>,
        <shivanand.kunijadar.v45@mail.toshiba>
Subject: RE: [cip-dev] [isar-cip-core][PATCH v2] factory-reset: Avoid
 unconditional stop_watchdog() invocation
Thread-Topic: [cip-dev] [isar-cip-core][PATCH v2] factory-reset: Avoid
 unconditional stop_watchdog() invocation
Thread-Index: AQHdgK/tTsP/iP9GgUCieC0R/O2ePrdJrrQw
Date: Wed, 2 Dec 2026 12:25:09 +0000
X-TSB-HOP2: ON
Message-ID: <TY3PR01MB110759170F0EBEAA4A13BF12BC54C2@TY3PR01MB11075.jpnprd01.prod.outlook.com>
References: <18ECC9A7B837D18D.2105781@lists.cip-project.org>
In-Reply-To: <18ECC9A7B837D18D.2105781@lists.cip-project.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY3PR01MB11075:EE_|OS7PR01MB17058:EE_
x-ms-office365-filtering-correlation-id: 4d3ef0ba-ca93-4237-7e5f-08df506f4e2d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|5023799004|11063799006|18002099003|6133799003;
x-microsoft-antispam-message-info: kBS2lhF689lBif1g10Rf09cUO2Wzcsj0kyuZG0DiBx/hqX0iNzj9BLwkvPoH/izPyhz2ykK/Nzjk7ZzwC68PLp1A8rVDDO22xsDHJmSZ3mGKikhN2bqaMHHBmMc7YsdB22N/n4oOCucIsCD7sjUYBpXsuy3VYLBDWZI7UhhlfrEEEPWWhO+O8N6M/RL+OxYR/06CWzH6ETm6WBtr286fQAwH2429go1ioAxdeISmGA6Ghk55iMkWVjLfwHhS/zaF0ITjfepxY7vC7GfrW/Xry8PlwisiMXE6a6uov1lLD6QgdzYhwXimYzZx25KWwHE7CCmylYhWowmFinkJSqNEmcaLqhctsY+rL3QHF5Il0V1O0tYa9byJc0chPVxylEhaAqG9NGwBg6ySg97ksXIfhG1fY/BvUREEpVUT51iv+X8/CRrwi2aztzA7kjpaQjn8FsIEF/T2/brzZmfOojC9EO8JeKAI9TvToSneTe1HZ105xWxnnT0HSpha2IdtK38+R4tpXUl+Q/0xQjV6Pje1w1r6swFQ5ZHNpDC1dib6jVT5pwVOy+GctV/e9VA03xzLQlL1xur7b2yz3R3H3GtgFqaseOuXK41+QJjtXAplxN6+D3hO42ZkW29y0MH0MsjnSaxXZT8/qGpbd7mCF0S22xzxpknWvL3u1j4swgb6rvQFGmvu9ui+gCCI7o/+NvjZr8tp+/688fhuVsXnjqPuWs5mB3X45NJfLAxn9tQRraQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY3PR01MB11075.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?QXd4VExodFZ5ak9OSHR5Tk5WWDY4WGt0WGkreXBXREdodERKWkpOaEdl?=
 =?iso-2022-jp?B?Y0ZTYmdIeUNUZmRSZkJvS2JvM2R4ZDhGQ1FjTUFwbmcrOEJ1RzNNRFNv?=
 =?iso-2022-jp?B?RGEySFVZU2pPa0xoZ1BDMXB0RHphMjVwRzVLb3VwdlY0WjJvVmJPczAy?=
 =?iso-2022-jp?B?cStHVW1zZnpDRmJVajEvWmMrSzdYVTA1RFBpUGgyeE91eDZIWjZxVHRN?=
 =?iso-2022-jp?B?Znp3cWNMMTRjZGcvOXpqMTVJRXl6ZlBNa0c5TFlLWm1TUUZ5b2hhbjA2?=
 =?iso-2022-jp?B?dnZCTzhqK1NNNms3WFlicElEZ2cvZ0E4dFl2VEVNZEhBOG5ZbFhmRGFU?=
 =?iso-2022-jp?B?V3V1MjI3N3VHUUVoeURFMlhQSGpSa0VvMHpOVWsvWjAwTTAzM2RDeDZD?=
 =?iso-2022-jp?B?R3Uzc0Rjci9VYkI1VW9qRmNOeXgySWtqNS9vOGFGZ3VTRVVtQk02Qis3?=
 =?iso-2022-jp?B?cEZSUWZqRktJTzNhdk1zQysvd1BXMzIzUWdwUFdDQjF6Y1BnaGdueFd5?=
 =?iso-2022-jp?B?cU1pZW5RTzZaM1NJWWl1dTdaNS93M0hGdmFPVUVWMmJkVjJTQncvT003?=
 =?iso-2022-jp?B?cjR5ek94VnE5VVp1WXNqTG0xUEFtYTJ6VTVTVGhleG5PYU5YSWpaUmZH?=
 =?iso-2022-jp?B?em9rcURSZXkyYnAyMG8vdW9ZZjZ6RUhzRllyZ293UTFxaHBCTDlkRmd4?=
 =?iso-2022-jp?B?TEhHYURSLzRPcEQ0UDRLOEVlVjFxL0k3QjREYmdIaDhPYzd2QTNmempG?=
 =?iso-2022-jp?B?alZ1VDhyd25lNHl6a1BUUi8zdTI3N0lYaTd0YnJIdzdBWWFPMEZTVkZB?=
 =?iso-2022-jp?B?eEovc3RsUm4wNit1dlB5TTU2NzYzVThRZHMzeEN6ekJHT1ZTSTJlQWhl?=
 =?iso-2022-jp?B?MEo0ME9BUmhYODRoUHdveWtGS2hla2hEZE0vemlLVFJhaWQyalppK2w0?=
 =?iso-2022-jp?B?dnAvVGhTeFNCOCtSckhtanB1TDZpVXJpcTQxRm8zcjVLd0lLUGVoTEw2?=
 =?iso-2022-jp?B?RngwOVNXRnFWYll1SHM5ajBZZVBVZ0FkODFkSXMycC9wRHBUcG1CV1hI?=
 =?iso-2022-jp?B?TGdndTBRclNKaXVDbCtobzNSQmtJSkdPSFUrUVI2NmdxOCtWZmt0SGxC?=
 =?iso-2022-jp?B?dk1ESit5Y0xVZkRWZWN3VElMSnZCLzFhNkgwY0h5MDh6R1BpTWNMQndi?=
 =?iso-2022-jp?B?SFRFcTNmVzM5YlRQMnVWZFNJVVptbjRnOG1YQVBHWUFBdGh4Y2xXTCtX?=
 =?iso-2022-jp?B?cWtwN0pBMnRvdktzNzAxOHUyRzF6bW5jMEwyc0x3K0xvMlBvaHZmSUht?=
 =?iso-2022-jp?B?WTNHZGVHY1YwaXlsTmsrWEdlR0N2YjdxcStnMVA3UUZ6TDdWdjJBdkYx?=
 =?iso-2022-jp?B?Zmp2TFVseTdlN1JYUGNYdmUrYzBBWUR1eE1BMXU1emU5SFk5akNoK3pX?=
 =?iso-2022-jp?B?Nmw4ZlhRaDJRVnJqZkh5OU04b3JwQU5oZTdiNURzNk5xZ0VjNDZNM0l6?=
 =?iso-2022-jp?B?bmV2RkM4ZmRsWjNSdHh3akoxaHhySTNia0FTN1FFd0ZmUmZkVFVhaU5Q?=
 =?iso-2022-jp?B?UENlTDAyWThUbFhiNG9HL0tRQ0NhZytZSWFaczZhandjdEhqVndPV01R?=
 =?iso-2022-jp?B?RUVhaURTMHJaQ0JFcnhNamwvNHpUU01Jd2NkYzNrSmxYc0ExVnFzbUky?=
 =?iso-2022-jp?B?QzNsTE5FSjhHRHVhS3FHUDRrbURmNUtMald1RVBqV0x4alJNa2hLcnN4?=
 =?iso-2022-jp?B?VFFnRlJoc01Zb01tc1RVTGZ5bTlEcnoxT3Jnb1QvdkRXV21SRjVnMzVn?=
 =?iso-2022-jp?B?SS9KaUlTb2lSNmhrTlJmWkNEYldrM0RWRFZnZ1pYVGVDRWxDekp5Nkpu?=
 =?iso-2022-jp?B?dWlDR09NNTJpVHF3Y3g3dUFaL3EvT2YrL1E0NlFCRFJJcVNMd2RWWitM?=
 =?iso-2022-jp?B?SDcvcThUeHNXUTNYMkJhaG43VENlTmw3N0pQVTRsV2IwS2xVWkk2cVJp?=
 =?iso-2022-jp?B?WWpqU2FUWEFUenNmeDJTZk9GbVdaaEFIdWNXc1RkVUtIelVZV1hDdStQ?=
 =?iso-2022-jp?B?K25lNEQycXJHMUJ0K25jKzlrTDF3WG4yZzgraWJNM0o5TWQ0dHBIMmdh?=
 =?iso-2022-jp?B?WGNDKzMrcGhDeFJDTWRidWFTTysxWTR5YTgwblVKV1VDcHMxQTZvUldK?=
 =?iso-2022-jp?B?bjkrVFpXV1BtZ3hYWHk2TmttK3FEZEdGeng0WWIxR2I5TVZDRXNjV3d5?=
 =?iso-2022-jp?B?bStSRlgwZ2VxUkNSUU9YVWVaeVE0TWdVYzg4dFBvemNsREtrM0U2K0Fp?=
 =?iso-2022-jp?B?TjJKVWlXYy9TTXJ4R2g0YTJFS3FqQUN6bVFTb2Z3VkMwWjJPb0YrMTdN?=
 =?iso-2022-jp?B?UUd4Q0VZYUFCUlR5T1VJUHFGaHRISzJTNXlMdDd3ZTN5b0tMc3VnaTZu?=
 =?iso-2022-jp?B?SWxsWTEyb3lFalZudk9mVGU1V2lqT1pYWVhZdTNwVW9PU3V5cURaMDhX?=
 =?iso-2022-jp?B?enFoWUZlaDlNYVVUVjZiWUYxdlhsdTNMVUhobGNZSFZ1dHhYUXNoOERs?=
 =?iso-2022-jp?B?L2hMSGFFb0RCUkRJTnZmN29JZVFSdnd1TTFkOQ==?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CP0LIr+YHMo736BEOMxgB1YRRNKJNBjgVk/pkJT7S6XjgA1x7IPZ0JW7y8p6cU6lMwV/GTuKPF1XMmfpiybHkBCCncN5TpbGaoRXRy2f4zAjuJhx/SmixFOboGsGbeWQqTzCmWXKxV3NJ8DU1//VDqkRF91s6HCCIp615eMNzlXCjPNq35W33HsUSLTQ1h/JCPPms7ash7wVHZPSXMaVor/E006YzmauL0/BZupkjE6HscSYlgYdgZKkZypyNQ433NBBJv2NwDtdjGjLqYkxdIW+SiOgPmRFH61lZL/SxPXMSZx9/jCKZH1bOugxOPuUraDpcbVlgg8tIPl7+ndjRA==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11075.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d3ef0ba-ca93-4237-7e5f-08df506f4e2d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 12:25:09.2583
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OcMqwWouZms7XMEQbv0LQJpArmtujEHMtggVB8D0YGJ5BRb/koxblU8iLXQbg5Fc1qwK+bRLqlIBdoqUqb0en0RMJ6Y25Z9mSvGce7gd0/I7yQ3J3aCK2oOYcK60Zvpj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17058
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 02 Dec 2026 12:25:23 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25278

Hi Jan,=20

Any comments on this patch?=20

Thanks & Regards
Shivanand K

-----Original Message-----
From: Shivanand Kunijadar via cip-dev <shivanand.kunijadar.v45=3Dmail.toshi=
ba@lists.cip-project.org>=20
Sent: Monday, November 30, 2026 3:03 PM
To: cip-dev@lists.cip-project.org; jan.kiszka@siemens.com
Cc: kunijadar shivanand(=1B$B#T#S#I#P=1B(B DITC_DIT-OST) <shivanand.kunijad=
ar.v45@mail.toshiba>; dinesh kumar(=1B$B#T#S#I#P=1B(B DITC_DIT-OST) <kumar.=
dinesh.h95@mail.toshiba>; hayashi kazuhiro(=1B$BNS=1B(B =1B$BOB9(=1B(B =1B$=
B""#D#I#T#C!{#C#P#T=1B(B) <kazuhiro.hayashi.f74@mail.toshiba>
Subject: [cip-dev] [isar-cip-core][PATCH v2] factory-reset: Avoid unconditi=
onal stop_watchdog() invocation

From: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>

Invoke stop_watchdog() only when start_watchdog() has been called previousl=
y.
Prevent unnecessary stop_watchdog() execution when the watchdog is inactive=
 or when a factory reset has not been triggered.

Signed-off-by: Shivanand Kunijadar <shivanand.kunijadar.v45@mail.toshiba>
---
 .../files/factory-reset-script.tmpl                             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-r=
eset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/fac=
tory-reset-script.tmpl
index 3216dc9..e9c76d9 100644
--- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-sc=
ript.tmpl
+++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset
+++ -script.tmpl
@@ -93,6 +93,6 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "fac=
tory-reset"; then
         esac
         log_end_msg "Reset device: $target_device"
     done
+    stop_watchdog
     log_end_msg "Factory Reset"
 fi
-stop_watchdog
--
2.39.5



