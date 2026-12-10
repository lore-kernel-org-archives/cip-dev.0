Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25126.1796920929429406002
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:42:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=q90ilxDD;
 spf=pass (domain: siemens.com, ip: 40.107.130.6, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lL9L8hvQPwcDlDZ8QCjhqjcjbB0kdxArG87dFgFgO+yy5AykAMN7IclUirYMFxJRE3P8BhmWZJ/swbcW6wDsgNnzO1CXwNhElNcEnj5sD2eTw7E776lwtjCtpUZeGPWwmmUpGaH67+9oiGfxVxTOKc1ZCYiSGGygtYiTz9ciRrKyfE2CS9BZeKY63xgWLX9Urj0h98rClvIs080DBvdvFMFLnqjvLzi/0dvscdDFP6v8QlQVGwolf36ZR4C0+R276zLodR7wuHN7Qd+/EPcoS/YEYquhOxG/ASXIi8CosmP315Kiqs10c0jtTd3sxwvIKUuxmsgflY54OO0oBbVVRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kds608rNinnseHx97tIV2yOE0KR66lAST8k1MPkF+S0=;
 b=DI+PGR1Ygj6LHWcmOm5kx4MoXlj+LqVXeyd+aA0QK7jfDhQeJCHd31fGDUp8ywu0Q7MX14N2oyrzfoh3Uj1hvizFv2NG7XcD6DsHEIId9ZZ3fzzY24rIS+IjCW1ROLOsHoIAV4WdPco6X40+aGHdvcz4IW5gh1W9zA4sieOL2o2OsYimm3LVhKs5LTksinhi632+DRb03KaKGWDEhE5C1dWvkENLYygGlp0w69v15YdSXgUPn3PjqoqbTt7QTLzMpke2PdvHq+oYHTkiqmP0SMHb55P2zky9SLVuBPPTzfGSIS6xQ8XzyM72UkSx7AOVNaD6X9v9x7gYz5WiedNXCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kds608rNinnseHx97tIV2yOE0KR66lAST8k1MPkF+S0=;
 b=q90ilxDDOxU0FO3Vf4EqtjIcSbMUTdWIpjGOIPJsO6Ts3tYIWKSrR2R2hQx3XqiCkj18MBmQhZmy2/GYqVzxHbhxuykfPjO+kCQzxlizTBisv9H/TAUHsa3GlELd9u+DP0w+GjvVXZe9MSt3HwOuRha/P14LCv3SzLy5p7BJvs5lXSMLLvesGIoVKhTJvj1bDTSn9b/OVY6Onllv+dcO7ifCF5jQk7uWLfgAkDvXRZEjqB04aAP3pwye/PthfjfillncldFWG+UEuz2HRzlxeJVKY5CPTptDgkTtRrWWvsNluW+Q/wMoLfYeM+m0Wq4WJ0I3XYDnvlU0UJTwx74LRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB5431.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 16:42:05 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:42:05 +0000
Message-ID: <60616883-9287-49e2-96aa-9727f8b4f3fb@siemens.com>
Date: Thu, 10 Dec 2026 17:42:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 04/21] efibootguard-boot: derive root
 mode from ROOTFS_CONTAINER_TYPE
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-5-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-5-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0072.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::23) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB5431:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9e8459d1-b9cd-4820-9744-3cbed7863f0c
request-id: 681d9b14-046d-4887-159b-08df56dc85f5
X-MS-Office365-Filtering-Correlation-Id: 681d9b14-046d-4887-159b-08df56dc85f5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|261102123227099003|10067099003|261026121527099003|56012099006|261022115727099003|261102130727099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261022105027099003|261022075727099003|261009223027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Zlg+C2DH1wwieg7qWzUJeSj5C2YoqtsqZyiK0rRR8+dhXxTcw7sBiPi/J3JcYWUXCA5fI7XwldTeygWfNM4WMAvlIc5dqDdQIZBsC+UCyRTCthR7rdGr+JlDcPEgQm75Ylj++H8fmtcCmANFjYvbi8NYfIyN5hdW1gnXDnP5EXdmitVNW7L45VlGbuj1is7MBphOOn1Ft6qsd6Gvw1OXbu0T6Nd/BtgIzEFM8dFHqCwAV/8sLYWhgurEjS2Ypapck3OnXiVSEX/8BvOa4tpu6PW0jUXZ81p5n/a5pBdjq092jbmKfUN3yJ+Rsk6GhVtWplBv3WVXz92C87aKPnwFsnLsOOGJ0R8GgcPMRCa/I1+y22Gimuehy1lEwVNfZWkjYQObk64c1Z7LQNlZXmnHFtb0BncyxfxSdTT1cG1+NPPCm2bJgXjmmx8W1Z0IpzjFJf2OSIezkwBiuneY851mcSBbgYJ9Tfy4k/JNuZN3urodVURJGgKcmS6Bs415y3TZTB94j48/duMQ3S+OTSaA7YuCgu4bpSSjGL9jzbK0pM0KNcOyIr9BSKNU83oDdsRBEM/8B4mLYI8bVrAFCt9nGd8pgOIjzZ8Gfll7dQoZbRB0Rt8Jk3Y7FT8vxu4x3GgrowWEDiz1NoEGuHmw7NsbR7dn7JyX9qGsmmD8mt844Ws=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(261102123227099003)(10067099003)(261026121527099003)(56012099006)(261022115727099003)(261102130727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlZYUGRGbWxQYzJUekJiN0YxSXBsWjdqaWN3TWNZZVVDNlg3SzVwR0pkeWFI?=
 =?utf-8?B?U2ZxRzhuNm5YSkVJaURJOU1mRE53cm1waDhIZmo0d2NjaitoMGdHUnZyZjB1?=
 =?utf-8?B?eVJMZWRCOVhRZjBHQ1JzZ3F2WFBTVGczZnJRc3NWdkFVMXAxSEg0WHJ1d0Z5?=
 =?utf-8?B?UnpoeExLa0dQVE5HdDRHZU9RbTFwekJFd3lXblBHTnBXd3VjTW5ySnJKWks0?=
 =?utf-8?B?R2lERncxZHQxSWV5Z1JrdjNZc0REWkVnTzlNZkNjS241aEFtYXEzU2dtSmtD?=
 =?utf-8?B?QTN3cTVENVV5NytnTEhOQVQ5Sk9McFNqR1E4LzB5bUFkZ2drNWZwMGQ3YjVG?=
 =?utf-8?B?RzF2YysyYTVlV0VxTndzb3BRMy9oTExQVVJwZXlDNHFNKzhxT0xpbHMvalFv?=
 =?utf-8?B?TkR1LzEzM1A5cEJCMXFMOWdjdk9ROHozR3dQcEtsMlR4eDlZSGpKRWhZb2dB?=
 =?utf-8?B?OWN5Tk82bVNJZkk3Qk1Cb3B0ZnM2a1dlV3hjR0NBMzhJVlZ2czBSRmxiSEU5?=
 =?utf-8?B?SDlpM1NkWENvd3lSK1RjZ0lCUEpDSS9WckFXS3dNbDUydGdZcXBJVS8wemZD?=
 =?utf-8?B?SEIzUlFwUTl5dmk4TmI5My9melhjMFpkNEFycUZaNHhEOUJId25XQU4wWTZp?=
 =?utf-8?B?YkdROEpsY2ZjWUNHZEJ0R0xqQ3pvUnc4ZTZZeE5IUTFhT3JBaG5MZ1pLWHNK?=
 =?utf-8?B?WmsyR0ZzOVJOSDQ5dDIrTjlsSVdISEcrZGxRUjEzdHAyUFlpN2VneWNPazF1?=
 =?utf-8?B?QnpUZFZYZE0zRmZ6S015czlMTTdlR2d6bW14WENUMTNOdkdpOGlWNFdQR0lN?=
 =?utf-8?B?N2s1NFJlZHE3b1NSUlhwQ1oyZjhxLzJBUGh5QUFYQm0vcGJlRFRjYUdxL3h2?=
 =?utf-8?B?T3RJdHFCd25PUDBvQndqbm1RN3Fwb1g2eFRTTjhjNFVXQ0RzY1lMM3J1WnJy?=
 =?utf-8?B?cXlOVXhTLzE4VVppU0lTaVBnclV3eHREQWhsaDlvcXVwbDFrazFPSWwwdTVD?=
 =?utf-8?B?MEZsNEV2ZUs3UmtxVWhZTVNzUU9BNFNBVGVPcDJRcWI2RkNJaW1CcWJDb1lF?=
 =?utf-8?B?b2RlSlYxV0Y4TVBQMEowcy9Sd2w2c3I3eXlQQzgrK2ZQQWlwQWxKT1ppcUxa?=
 =?utf-8?B?WmtPeTByY2VwdTdCOHNxL0phWWN6UHFIdWRqeGtoelZiSGNwZjF4NjkxQWEz?=
 =?utf-8?B?eXFrWWZSN2VTbXVRS2l5MHAxYnRTZ2NoZ1p3VzNKdFBKQW1HdUlPa3gyRFEw?=
 =?utf-8?B?VzJONjhTVWVDKzBqM05BbXk5dkVQQjZKeGlSSTcxR2hTZ3ZIWXFyaEFoY0Y1?=
 =?utf-8?B?Snp1WkFtWWc1ajFrL21ibTl2dGxhdkF1YzRyZlRxb1FyaVB1dGRIaEcwZE1k?=
 =?utf-8?B?bWNFemRDdkdWbC9PeWdYeHpuUHZNVHMxVFlBN1NzTXBnbDVaUGpTZVFXWWd6?=
 =?utf-8?B?Rmd6dUJmN1huUXYxNGE5RnU1WDJtdFZKMTBCcWROOCtpalU1MEJiSjdYNHRh?=
 =?utf-8?B?cVN3bTZXNTJKRjd3YVlTaHFBU2MzYVJJTi9YN1gvTWlYbHlKeVdMY1V1VEh1?=
 =?utf-8?B?eU43OHB5aHp1ZXcya2Q4a3J6ZDllUXdNSy96UW9mSjFoTzRLRVBkMUU2aFYv?=
 =?utf-8?B?aXZlcy9zR2FYemFEK1N1YWxaZWhrSHV3VVJZSzEyOWVTTzg1S3E3ajRXNDVM?=
 =?utf-8?B?OFo2bWNBUjdRTnNnaUlSN055Z2REUnFwa3J1akV3QVR4cVFRZEVHYkNQdlhT?=
 =?utf-8?B?SWpVZU5SMDF2R3pPd01BckJ1eitQaE9zeUNPQkJqb3lzQlgzQzNpQmtvYUgw?=
 =?utf-8?B?eTcwa2M4RGZ2YXh5NzN3cnhNeFRINnlOdy9sTFpjTGg1ekNRV0JNQlZEWWwx?=
 =?utf-8?B?bE5XcWoxZTRWallYdGRFd1piTE9tdncwaUFTdkovVEJ0dGU1TFo5cFRlTUJS?=
 =?utf-8?B?cnRXOU84b1FqYnZtK1ZmN3NSOGREYlJ3N0IrSWlDdHZhQkxQSmprVGdXMTFp?=
 =?utf-8?B?c2QxUHFvUXd3L0k0MS9vVHhRS3pRaWFBZjY3b2hxY3F6NmdBTzZYSFRQbm14?=
 =?utf-8?B?WWZzL2F5cmpyLzdTQUZKTjBTU0NVRVJDY1pUeGVjeGhqdXk3OXZvUkQ5YzVN?=
 =?utf-8?B?eUZ2NUJEN0lSUVNORnltazJrUWMzWjFvMkt0dzVUN1ZjVTg2bmVucDhxRm5i?=
 =?utf-8?B?UEIxM3lSYW1xNm9nV1BaaldkQStCa2NJMlJsbk9wcFd1UGFKTXdpcEJMT0V2?=
 =?utf-8?B?RGtSZjZxWjJCRVNXK0NQQmV5VVd1V3IwREszeUZoVmhYZXUwNHdXckpibmZo?=
 =?utf-8?B?Q29aNGVtQmVCNUp3SWtEdXBDb3VsWTIxM3FieFpEWHRIYnJoa3N3UT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 681d9b14-046d-4887-159b-08df56dc85f5
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:42:05.2827
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NEM957B2MvoFuhodf2ty7mFthRXcMod+n179FYXEy00qnNAlTCHfpRoE/Y4Te70tdPzX5/i5cIEy1O10DkntzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5431
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:42:12 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25335

On 26.11.26 11:29, Quirin Gylstorff wrote:
> Whether a partition boots an A/B root (abrootfs) or a dm-verity root is
> decided per image by ROOTFS_CONTAINER_TYPE, but the wic layout repeated
> that decision in the wks sourceparams abrootfs_root=y and verity_root=y.
> Two switches for the same thing can disagree, and wic .inc files cannot
> be parametrized as wic does not expand BitBake variables there.
> 
> Export RO_ROOTFS_TYPE and ROOTFS_CONTAINER_TYPE to wic via WICVARS and
> select the root mode from them: the "verity" container emits a verity
> root, no container uses abrootfs. Remove the
> sourceparams from ebg-sysparts.inc and ebg-signed-sysparts.inc.
> 
> Empty variables are not exported to wic, so an empty container is seen as
> unset. RO_ROOTFS_TYPE is never empty and tells the plugin that the image
> exports the root settings, as opposed to an out-of-tree wks file of an
> image that does not.
> 
> This also fixes images without secure boot and a verity container, which
> used to get an abrootfs cmdline although the initramfs has no abrootfs
> hook in that case. The signed layout now follows ROOTFS_CONTAINER_TYPE as
> well instead of always selecting verity.
> 
> The sourceparams verity_root=y and abrootfs_root=y are only used for
> out-of-tree wks files of images that do not export the root settings. If
> the image exports them, an explicit sourceparam that conflicts with the
> mode derived from ROOTFS_CONTAINER_TYPE fails with a WicError instead of
> being ignored.
> 
> With the root mode following the container, dm-verity can be used without
> secure boot too, by adding kas/opt/verity.yml or selecting it in the kas
> menu.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  Kconfig                                       | 12 ++++++
>  classes-recipe/read-only-rootfs.bbclass       |  2 +
>  doc/README.secureboot.md                      | 12 ++++++
>  doc/README.swupdate.md                        |  2 +-
>  kas/opt/verity.yml                            | 18 +++++++++
>  .../wic/plugins/source/efibootguard-boot.py   | 38 ++++++++++++++++++-
>  wic/ebg-signed-sysparts.inc                   |  4 +-
>  wic/ebg-sysparts.inc                          |  4 +-
>  8 files changed, 85 insertions(+), 7 deletions(-)
>  create mode 100644 kas/opt/verity.yml
> 
> diff --git a/Kconfig b/Kconfig
> index 163813b9..929373d9 100644
> --- a/Kconfig
> +++ b/Kconfig
> @@ -338,6 +338,18 @@ config IMAGE_SECURE_BOOT
>  	bool "Secure boot support"
>  	depends on HAS_SECURE_BOOT
>  
> +config IMAGE_ROOTFS_CONTAINER_VERITY
> +	bool "Protect the read-only rootfs with dm-verity"
> +	depends on !IMAGE_SECURE_BOOT

This looks strange: verity is mandatory for secure boot. I suppose it is
technically selected elsewhere, but the it should also be harmless to
have this option force-enabled under secure boot, removing the
configurability.

> +	help
> +	  Wrap the read-only rootfs in a dm-verity container. Without secure
> +	  boot, dm-verity detects corruption of the rootfs, but the root hash is
> +	  not authenticated. Secure boot always enables dm-verity.
> +
> +config KAS_INCLUDE_ROOTFS_CONTAINER_VERITY
> +	string
> +	default "kas/opt/verity.yml" if IMAGE_ROOTFS_CONTAINER_VERITY
> +

Why do we have this option again? To test dm-verity separatly from
secure boot? I doubt this is useful enough to justify a kas option and a
kconfig entry.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
