Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8507.1797592627109911947
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:17:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=cT2dMIA4;
 spf=pass (domain: siemens.com, ip: 52.101.69.43, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H8h3go/dlGLR5R6Rr+qxseFTYq6+j5IN8CeAn5tPzXhRzVnhUlv+2AWu1whaLdpN+rsGhC0MWwV/3Tfmfnph8nKuxo2IRrhOLCja4qPgTA4Az47YLn1pNAMoD+bqTbTqEg8rrWS5RTNX2mBvd0YC06QdplJBPrHPWOnb8REMXGKPOv4fEoZAx6tIrknIlySuj5NiYbEC+DaD5sdFl+Hu4qX47q8AlniA6Rc6OUP1UqDd+DRw/TUcItcmge1LKf4xhIsrQVttCI2qKOWGNqAJMyT3ha80ygSs+4jSoFYhshpyo6N/zg+oMNgQUOktcw4/gwyI+2aQNEQnaGg2yKZWiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nh4MXqaFAz/J6G8O5J/DDpm4qrLByFAuJzoH0bhnisY=;
 b=aVH+w2o9XUQi3wQ1EJc8fvxMBWnTXHBR35wpYANrxS2BgJS1ZOPgb6UvgewHqLg467Wz9sNL44B8qtKLeq+AEqTQ/ByxPl4Qacjq9gmyBqVqLg+BtJW6n0iPKHk1km3HgjOOTPmQow0vVJ/T3/v64KbbFOBSWnRoa4/9DAz70Z6mQxR/4kc8cS3QfpNDVIx3H75l+X+4J0TtSyRP8RSnbFgfooJCgBR/GAFUQxTfHL3A4NSX49hQMLtQYq7tRU9KySiNI0NGItUngXEhJZuW4Jgw7JErT5h3epYngXJhFj8a/Z7SZ/nBQTzWeNyZih5tS1No623M40vMAs6BqqmDAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nh4MXqaFAz/J6G8O5J/DDpm4qrLByFAuJzoH0bhnisY=;
 b=cT2dMIA4RKY9I3tQK9nr7IQyp2mDNSptmELSc+C+r97fNeqgJ0NjGQyuzoclWUfC4uD8HIgW+nkrziZMMV/erck9G6Vz5t5qTEbCmVa7aEXoDF1zmPis/dmG2haLP7TKvDVnbOU2DMHMT0/EVn0UH50yAOIqb3H858gJHTyu1nZ6+QEN5Jc+dU5glz1FOSFrGFcSk2HOxR4UkYgyuRMamopte3F7cBgL0n5UTj8CTcrAmLqQyS7DHZzS1y7Plap6jGipbWoWpid6DB0INzFA0lUWQDkElWsBBPsG6N9FAKejwIxvjwmb9ZuZ8nVPraG6gRe88O9d3H2Ujsna2D9Dlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PR3PR10MB3754.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 11:17:03 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:17:03 +0000
Message-ID: <6bcec46e-02c4-421c-8a5f-89ec58a1048b@siemens.com>
Date: Fri, 18 Dec 2026 12:17:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v2 1/1] efibootguard: disable testing
 instead of removing it
To: Felix Moessbauer <felix.moessbauer@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com
References: <20261218111508.832639-1-felix.moessbauer@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261218111508.832639-1-felix.moessbauer@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P192CA0030.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e1::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PR3PR10MB3754:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0790ebee-e837-423b-b61c-cbc0396b1210
request-id: 3eada592-9755-4d10-f9c7-08df5cf8712f
X-MS-Office365-Filtering-Correlation-Id: 3eada592-9755-4d10-f9c7-08df5cf8712f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|12006099003|6133799003|261009223027099003|55112099003|3023799007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: QI7vYeNV1FkVUfjRxj1rNQkQmQt+oY0LaJeXBeJh3UMCPAX1JaeUrzEMhXhVr5vFhrE5BD+CtoFUOtTTbR4gu6cNpo6LqVJV1RI5lWTqjOj5J/K34hhTnJzxT0u5kq1vIOye7WJZwylVm8ciYx15zGflWl0MoEsNRk7smTUxey0MBzU999UpBcT0CtwpGeMWu3Z1ajhstdAR+JI6WnbrYKXs19Eu6Wd9Gyx9vvmM2JgnMh86OQ+gKnjDFAqy14P0dvqUl7ItrXUp9WghOCOKOQhYP95r1hViOIIqhBSMSUGrGHheCQe97NMXOwGKoPXJUstX8fLJ+SbK4VDxPiqD1EEJKObET1XT3dI0hZOxUH4qBu1nJjp6O8cBSWIe7JECQmQ5FbBFhn4xq/Yer3wJko2nUISkvRKZegPGshMbT19bih2INVdD/gvSPYr0XLFXsQdKwIIRyJFgeB9oDG3oQ8CmBQmrcAD4xtfniZnb47ndBFqf5rrhWrKd6GhFucj5/ryMTOj/v9b9v4Kxsd2BKEk7+b4+7kxxDxjzxxGQz5eZu2ufzizSOpkHE5NE4pHFBnL4K1PQF5sPvAjv1bitbOsdAHdJN/8h/OfFcekO1UoQYkZYLFY/z0+kMCTN1JmP
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(12006099003)(6133799003)(261009223027099003)(55112099003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZVhZcDdZUnE1SHdyS3pmcWNNTmRNMi9QdExuQ3ZqbURXTUVEeXVYZTE2bVVU?=
 =?utf-8?B?SnM2eVF5aUtxZGs0WkNtTy8wZVkvYmNkbzNpdUVNRkVRT3EybnJacDc3UWhI?=
 =?utf-8?B?RTZabUhTaktjbnZiM3NsK3paUjA2Skdoa1JYRVp2bnpXelFtSVNWUU5pc0Y1?=
 =?utf-8?B?cEJFU3dXcmo1Q2NqSzNLRStVRE5MN2hxNFNHTjZQZ2lWWGlQU3kyRXlwYTEw?=
 =?utf-8?B?NVJPTVcxaDZxT3hqT05tb0FJZFBCSGxweVJvNU5Pdnk3aDRtYWdIbU1EY0Ey?=
 =?utf-8?B?TndXNGNEL2hoR1ZRUVhIeVdSakpWWi8waGtZNTJRb1d1V1dSbTlkQWdBc29L?=
 =?utf-8?B?aVVlSGFlaUc0b2REcnp2bGFLZkJNL2d1VmVzV0hyK3VNeHJEWDcxb0JOb3Ns?=
 =?utf-8?B?YWhQM294K3JyMUhDd3hNK2V5WEVDWnJqM1FqVVZxUkx2SGhjclRPOGViREFp?=
 =?utf-8?B?SC93KzR3S2gyWXc3N0tiTmJrRURtdVBTMXdRcTB5VE1uNFc1dCtINzhyR3dn?=
 =?utf-8?B?MlU1RzN5bVorSlphWVRSUmNTVTdEbG12RXRLb05iaGkzNVY1Qlgvc2JTY2xS?=
 =?utf-8?B?ZVVGVGk2Q0M5VTFFRDdwZVducXdtWVZPYUszVVp5dEExUWdweThpZ1k4R1Bh?=
 =?utf-8?B?MTlJNCtHdE42cGZaMDNDVTlJL0NabDBDWUlZMm1NYTU0VEhtOVQ4SGRvZDcw?=
 =?utf-8?B?WjlxVEhCd1hVS29uUGpTblQzRXl4bTJNTDNOY2RXYTVxNXJKM0ZCUXRtWXdv?=
 =?utf-8?B?TWt6VGx4ZGR3T0F1WjBPQVZMcTkxOVFaZFBkbmllUUtEOFhTQ3hET0w2VmU2?=
 =?utf-8?B?c2k1bUtOVXNKUE0rb1FkdDVUdW9XSFFUNHZhaVNlVCt4M29qczFlejRaNHRh?=
 =?utf-8?B?WGlXRzRKdzJFZEZvZ2VNbldsczFpY1dEUHBaWStzVHdsVnpkWnpaZlpyVTQz?=
 =?utf-8?B?OEYxNm85T2tMenBHREp3azhWOGFreFZQWWJhdVNKK3NVamNLeTlreVBLZ2Ft?=
 =?utf-8?B?VUViaWRZM1VRU0ZiTGdxTHNyWTBLSFJCb0ZmdGZPSkFOQVZJQUVxUzY5TkJT?=
 =?utf-8?B?SFkxdlp3aERxNWxiQWZpa1ErZkFvUGVFdlFaTDZzdGJGMTVmdHJyOHBoSlVs?=
 =?utf-8?B?eWNxZjUyKzZBZGlxVHVSamJ1aTZlS0Rmb2dWLytLVlk3WmRrMUg4cWZQNFgv?=
 =?utf-8?B?SVpDemNrbVdIbkp4b0xCdlJEMnVRaDg0MWhqTWxkSFhoTXE1ampROE10RGpv?=
 =?utf-8?B?bHZJWS82Wk9OR1RrVnRIS0dXUHFUaTJrZUFjcmV4R003Nmp2aUZFWUEraVN2?=
 =?utf-8?B?NVV6WDAzR0lpSE9VWG91M2htc2hRMEQ0Z08rbFcrQ1BaTnV3WVg5ejRwcS9k?=
 =?utf-8?B?enFCMk81eUZqZDhBZmNObE9kSXpsOFc3dGJYUS9UNVJaRjQ5K3JjMUROc1RR?=
 =?utf-8?B?MytwMVpRSHgyeTZRc2puOVJZdGUwYktobUl3dXFBdVR2SHBXd2h3SlBRRFJl?=
 =?utf-8?B?L3AvOXkzU0dLMVVVVGhiVUdoZERwSnRxZVhBS0RiVHh5bURXYjNaQlh1Q1Bl?=
 =?utf-8?B?MitmS3lKNU9RbWp6VGxLSjVjMnc5Wjd6Q2ZyUHRzS1VuaDZhSTA2bVN6SjRh?=
 =?utf-8?B?OGsrVzE4dGlYdE1BckVyWEFLanhXdE9jR3FaaWl2cENBS015Vm5YaDFDcmsy?=
 =?utf-8?B?eG02U2s0a1BOYU1RcjF1S0hvcHRTTHVjR0dOWjJsa1pEaUxzWkJCdXFtb2Fl?=
 =?utf-8?B?YUxxM1UxM0lXMTJmZG5xTGVxbTg4MUt4MlhhbUcxaUxMNTlveUtDWElaRnpL?=
 =?utf-8?B?NVF3bHptVk10N21oYVdES0JVY1RoYm1kYy9zWXpla21QYXlFMUxaZTlUS25l?=
 =?utf-8?B?Y3BxNTNRSDlRTzNKVXJwTzlua2ZDcDhaVFQ3Y01RZ0ZnQ0xGT0I5UXdVL1FV?=
 =?utf-8?B?ZWJYb3owZkFTdnJmMVY2VkwvakV0alJlbkFPLzZGc2FZQm8vTFhlbTdCY3Ix?=
 =?utf-8?B?U1J6Zjh3anFwMHpjUzJmb3pVbFhLenJOWDROY1ZPb05ub0hkdDE5YlBaNGly?=
 =?utf-8?B?VmEvMFZuRmdRZ0xQMWxkaUU2Mkg4REJYWUw4ai9Sd2YrODN1YmFZKzhKVW1C?=
 =?utf-8?B?dEJpdllLY3FWYlJ5aStRQnU4NEdxblA2NlJUMEFpTkpuMEVEZ0FCcjhtb2VN?=
 =?utf-8?B?OVNoWGtpYlZObDltdGNIYTBOd3I1a1ZpSjdvdXN5bVNsRTJWVVBpeERhb3lx?=
 =?utf-8?B?TWc0M3Z4c3lEck5rcytHK3hjb0VLTEVCSG1yR3NscC84cEVrNWdWckx3Tmdy?=
 =?utf-8?B?UWc5dytLazhhMXVZcWhudElPcWRFbndTeC9FcVVpRVNCVlpPQVZQZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eada592-9755-4d10-f9c7-08df5cf8712f
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:17:03.1365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nD2Svv1I3Ucdzz92W93nHXTNuuWZRYTSMQiJRyAGUPex79X5eHNHmRC0Y3Q0wsU1NpJ4JrrQwmgT+VePQBpzaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR10MB3754
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:17:13 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25444

On 18.12.26 12:15, Felix Moessbauer wrote:
> The tests cannot be executed pre-forky, as the necessary dependencies
> were not available in Debian. Currently, this is implemented by patching
> the debian control file, but this also disables testing for post forky.
> 
> We change that by just setting the build profile / options, which also
> allows us to drop the patch. On forky, tests are now enabled per
> default.
> 
> Signed-off-by: Felix Moessbauer <felix.moessbauer@siemens.com>
> ---
> Changes since v1:
> 
> - deduplicate inline python string for EBG_NOCHECK
> 
>  .../efibootguard/efibootguard_0.22-1+cip.bb   |  6 ++-
>  ...vert-d-Enable-unit-tests-post-trixie.patch | 41 -------------------
>  2 files changed, 5 insertions(+), 42 deletions(-)
>  delete mode 100644 recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch
> 
> diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> index 570f42f8..9fe2862c 100644
> --- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> +++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> @@ -22,13 +22,17 @@ SRC_URI = " \
>      https://github.com/siemens/efibootguard/archive/refs/tags/v${EBG_VERSION}.tar.gz;downloadfilename=efibootguard_${EBG_VERSION}.orig.tar.gz;unpack=0;name=tarball \
>      git://salsa.debian.org/debian/efibootguard.git;protocol=https;branch=master;name=debian \
>      file://debian-patches/0001-d-control-Make-compatible-with-debian-buster.patch \
> -    file://debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch \
>      "
>  SRC_URI[tarball.sha256sum] = "6c68c541311dcc8c2be0042f7887acc2a24d2ac68a88d426380fdbda9f476ae8"
>  SRCREV_debian = "5d27085b1fcacce130deecc5347792437acbeda6"
>  
>  PROVIDES = "libebgenv-dev libebgenv0 efibootguard efibootguard-tools"
>  
> +# deactivate testing, as only supported after trixie
> +EBG_NOCHECK = "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME') in ['buster', 'bullseye', 'bookworm', 'trixie'] else ''}"
> +DEB_BUILD_PROFILES += "${EBG_NOCHECK}"
> +DEB_BUILD_OPTIONS += "${EBG_NOCHECK}"
> +
>  S = "${WORKDIR}/git"
>  
>  PATCHTOOL = "git"
> diff --git a/recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch b/recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch
> deleted file mode 100644
> index 2eb3c807..00000000
> --- a/recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch
> +++ /dev/null
> @@ -1,41 +0,0 @@
> -From dce9246ecb5935d815a1b2c1975af00d542da562 Mon Sep 17 00:00:00 2001
> -From: Jan Kiszka <jan.kiszka@siemens.com>
> -Date: Sat, 13 Sep 2025 07:29:35 +0200
> -Subject: [PATCH 2/2] Revert "d/*: Enable unit tests post-trixie"
> -
> -This reverts commit 2bba3769aa3a6d80180ed96501e7b2a852f30b78.
> -
> -Only supported after trixie.
> -
> -Signed-off-by: Jan Kiszka <jan.kiszka@siemens.com>
> ----
> - debian/control | 1 -
> - debian/rules   | 3 +++
> - 2 files changed, 3 insertions(+), 1 deletion(-)
> -
> -diff --git a/debian/control b/debian/control
> -index c56dd1e..684fc1b 100644
> ---- a/debian/control
> -+++ b/debian/control
> -@@ -7,7 +7,6 @@ Build-Depends: debhelper,
> -  check,
> -  gnu-efi,
> -  help2man <!nodoc>,
> -- libfff-dev <!nocheck>,
> -  libpci-dev,
> -  pkgconf,
> -  python3-shtab,
> -diff --git a/debian/rules b/debian/rules
> -index 12a3ffb..ee00053 100755
> ---- a/debian/rules
> -+++ b/debian/rules
> -@@ -20,3 +20,6 @@ ifeq (,$(filter nodoc,$(DEB_BUILD_OPTIONS) $(DEB_BUILD_PROFILES)))
> - 		tools/bg_gen_unified_kernel
> - endif
> - 
> -+# do not run the tests until fff is available in Debian
> -+override_dh_auto_test:
> -+	true
> --- 
> -2.51.0
> -

Thanks, applied.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
