Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.21])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8369.1797592281631756228
 for <cip-dev@lists.cip-project.org>;
 Fri, 18 Dec 2026 03:11:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ixSKpjKM;
 spf=pass (domain: siemens.com, ip: 52.101.66.21, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J8Bo2ONM1NriL7XuvIdSLEDSB6sonY2pOd9rrDCew1ax6UThC45lZxhTwiWVGVmPnbcKKrCk8yCB4AddhMQ24xUJLm863NAkR7ENfXR2xSWZ+PjMUKWnB1ZE8TeXMILLFuEk9vtTC2egheblw0p/CJzdRVgsDcAsuomeObL/4RuK41e9sUklYKCIDsjAXcdeY1M/yCxY2ZwPUl2qKM68I4L8sNUNZalfndOIK5uhW/YJpJnRPIunKLU+b+X7ooUZfU+I+oqb36F3crtj8hIoYfp1jWwlXWY+abQmIX657eaXVL1rZH8//9icjRj3nRVbcnjdeGW2Pt4VGreIiWkPfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bhgmS63gUJPalngZgiUpEztdbxGIrrMQ92QbBlh+pHk=;
 b=nsjPETXr00j6YVwf2nG53X+idfxsxUCnWVRW1Vn1OtFH7FRWO/cy1bMi4z+IXzvJ+ws9dOflXuSkuiOWzw7yrSTabIJ1jDnpEWBnqDsj2xwHkiyaWC24ov54QIVYPBkwD2LvIwlaEZabN8cXGdAmF+2uJlkLf8nrgLknEg/Wwa/L6te0MJAzJSH79gk7DyOhVWklS8/aX4ARp+tZN2w0OK0SKzNTMOuLFqyTxDqyV6kQr1yiBb9FeOwqSJsCNPXAMVDHptYMdAO/bCuqIYEq4zagFbqAAf2/FG+78F2uljrSSzwb6aHXRfFsaazusN61dM8XzGU+M6aI0pt27eomUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bhgmS63gUJPalngZgiUpEztdbxGIrrMQ92QbBlh+pHk=;
 b=ixSKpjKMU/rugrYSdGIIMy1p2Pooir3R8hLh6rMZRwzHCrczgPE3oaIcHX2RRdwUD3+2JIbn3JyfTVJtjIOk9FuBlybyIWSjDFWiMYcpG+xPPW4338dml3KAKbnZF8gytSa6E5LQp6dc4WIbfxzuqSXl1JMcwof38kH1mMslHi5AZUnIWoYOK/Ys3w0cWZautiKXYP4xygPdJ57qsfsiMLca1pMZ+rIPtmr0w/OY08JuYNwCjOBFM0KNlnleUQpvRUxn4NRlwML4gMu5njAfM35UzpAnOT5rgLPFyOqSMv4AEIyKD4sWYMgyPHzS4m2XnyFKC0wokN2uLAMpB3aGdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GV1PR10MB6146.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 18 Dec 2026 11:11:16 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:11:16 +0000
Message-ID: <40211279-fd9f-45b5-9bff-36b8bace6cbd@siemens.com>
Date: Fri, 18 Dec 2026 12:11:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH 1/1] efibootguard: disable testing instead
 of removing it
To: Felix Moessbauer <felix.moessbauer@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: Quirin Gylstorff <quirin.gylstorff@siemens.com>
References: <20261218105100.682871-1-felix.moessbauer@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261218105100.682871-1-felix.moessbauer@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0411.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GV1PR10MB6146:EE_
X-MS-PublicTrafficType: Email
client-request-id: c90b89db-c448-4610-9364-c6bd7aa05852
request-id: 1921709d-295c-4ed2-d384-08df5cf7a29c
X-MS-Office365-Filtering-Correlation-Id: 1921709d-295c-4ed2-d384-08df5cf7a29c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|260925021911599003|55112099003|18002099003|261026140227099003|261028144727099003|10067099003|261021121427099003|260925021311599003|260925022911599003|261102123227099003|261022075727099003|261021123027099003|261009223027099003|261022105027099003|261026121527099003|6133799003|56012099006|12006099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: fKVatNtxyX7dMzY6I7c76PJ4efejctEErbRSN9QYJIm7S2GDm1zuyIPhzC46oer4mSHX/4CD9+zgOdnlWHikr3AfBQrXYcl9dqox63ia2kY9PTsNiCz8AnnNJJCVGb0Hgx0FEACIFM2bQ4HWhp2FKLfWdwO5D2hKkUACorYIfea/Cit4CWvMme9jP7sdk8AtMi280s0yEn3fRmue9/cVMEgtU7fVM9C8IIFBmlQgSs9w2XpOR83pWv6vfzAsR/ST0r/S8sFYW57uFxy6+1no/7AGtC+i71XHivVN+cb+/GADKDGEM6ZcLLPjgQ7HZoJanfe+xDLO+aD7SuIw81APmgU8ieTUUHo8ck89l2bcKQGrI7BeoGu+77anU8w8W7UkJlXzysj/o56EzC5RlOxeikpeHLoOeURxhBLDmeHptS039DWKEhkKfO5sqlMR2OgQp+vHBsG3YaBsFyqIUFd8d/EEiL+ffsCy+sT8gXi/P2JB6qSKbRzWMlybErwvVe4orbOG7V3s0GUbWvmfRunylwEWYhBrSgoqtxzBJiVR3CHb+hv1HV11UdzYFtwhMhAoCjgTLlxSNxibVsBM+ZwY4R5btQxhm4kNehnerGEkvLEyzQdaTf77vpeLLEcDMdRN
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(260925021911599003)(55112099003)(18002099003)(261026140227099003)(261028144727099003)(10067099003)(261021121427099003)(260925021311599003)(260925022911599003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261026121527099003)(6133799003)(56012099006)(12006099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WWI2UVZDU1RQSkwxemRlbTRRUUpDM2FydmxNWVpvemlCR0J4a09XV0lvbERt?=
 =?utf-8?B?NFlOb0hiTDFuVWozMkpSb1RvaTcxeUtaeUpKaHowUDl0SE9TVnBUWTR0UWRy?=
 =?utf-8?B?UVNYVXVVWnZXRVJWeEp1MVc0MEtVNDRkMGl4UHFJMzNDV2hTQ3Rzc04zZWNH?=
 =?utf-8?B?Z25ZNEcxbko4UnhleUZoOEl3MFloV0Jxc2pLbnJVeXA3aTFzTENXbVVZYXc2?=
 =?utf-8?B?bUxTMDdHQkQ3bTQydFpLUGVnRVJ6Z0FjejltQ256M3VENEc1ZEpGRUxhaUZ4?=
 =?utf-8?B?UWkyaGtUUXgvaXhSWGdQNVk0aHRUYWVnL3Q5Vk82bEd2Y1dTVUo1dmRyRVFj?=
 =?utf-8?B?TUJTeVBtZzluSHhwSHVxYjFoRktZeHVqRWJobXk4NFp6cjlMRXNxTWhqaXpv?=
 =?utf-8?B?M1pGa3JhWXFlMXdRNTZrK3pTdnpKYUUwOHN2ekVxSzFYbzM5UHBKYlhBeFY4?=
 =?utf-8?B?Z0lwNjBGQk9Mc3hESWNMMFoxcDhJeS9iTXZyRVBNUXJSMWR6c1Y5NE8rZ05N?=
 =?utf-8?B?ejcxQUIxRnpFS1F6Y291OTF0Y01ZNXU2azBTWlVzT2F2ZndBRjVtckhNRGhU?=
 =?utf-8?B?MjZkdUVUVG52bTRTeDk3b0JrYnJuRW5haHhzM3Q2ZGZoV1RER2lIRkJtcUpX?=
 =?utf-8?B?aTZ0dS9kdEJaaUFXQ2lNejRaSlk2OFpLaXl1dDhwTnJwYlBQQkVoUW00aGZH?=
 =?utf-8?B?WjAyWVoxVTl5UHBhL25BMGJSVVlPN25WbW9YVjdSWm9XVWQyZ056L3JOUHZr?=
 =?utf-8?B?aE9DQ3ljNjlnS1pOVWUvZGNYSTdqcWN0bnhlZXMvRzNCSHpTeE90Q25MWE9l?=
 =?utf-8?B?YmE1Vno0NkFtTFd3SDF5V2JkYWR0Lzh2Z1Urb2NrWmp4cVBmZFBZbENwRGlG?=
 =?utf-8?B?RGIrVHVGZDJJQktVU2ZYa1lEd09HNWhYdnJmZE5lYS9JeEc2KzBnSlZYQjIr?=
 =?utf-8?B?T2xoNkV1bE1JdmRldWwxc1dZdUxSQUU3S0FhVGhTdG8zRlZtcWNHd3hlcUJx?=
 =?utf-8?B?UFBDQUFPTGE1MlZlTmhlTkNWMVovNnQ4SWtUV0J2OWNWWGtxbzltVWZqZHlW?=
 =?utf-8?B?WWtIZ3Jsd1JGOGFJZEdqZll1My9hejdCbGNRb0JObm50MVRHTGJiMTlVU0Q4?=
 =?utf-8?B?U292dE1JdktNeWNFNXRaOW04K3NyUFNmQjExYkNqRmhaMlBDUUppaGh4eXB6?=
 =?utf-8?B?Zi8zVWF5T3AwRUJycGJ3ZmZGM2xVVjExdU9sbkVvRFAzV2grbWM2b2s0Y09k?=
 =?utf-8?B?NEhUcU5lQUtKblovRDFJK2xOZ0ZQS2Y5RzFoamNGd0M1bXhHNzRwcytWYXh5?=
 =?utf-8?B?OWU2V0lpQmR3MkNlT0ZyRVg1S0c5WGN5VVJIU1FBVUlPVE5VcFZVeVphYzRW?=
 =?utf-8?B?U0hZdWxEUjgrT3IzSzJHangvY0hsamRqdFpOa0QvSzRXdldYUTRMWXF1SEVV?=
 =?utf-8?B?VHRDODBHNGRvQ1BhNHNtZWVkbEt2UjRNbGVjY3I3UnU4VHJsRGFQYWcvRlRD?=
 =?utf-8?B?WlVmUm5ySFJ5QWpQVk12R2JZbTNhVG1GY3dUNy92KzE5VEdTRDQxMXpCMTVa?=
 =?utf-8?B?bUY1akFHSFRCWkpPZnNyYkxmbUM3NU55VllDRms0LzdubGJUSkRLS1hWSExu?=
 =?utf-8?B?dTVKRTNiRlBPRktVTE1pNXVhbWlEOGFpSUt1b2IzaXluZkNnelg3YW9CTC92?=
 =?utf-8?B?S25zaldiM3duTC9ORzdMeEYrd2E2V3lWS1FDV3V1Yi9LZHNaRGhBeHQwMDJW?=
 =?utf-8?B?b1pJQU5lUzVWQnR5SUtFaUgzc3JtTlBPdXN6d0YyK1V3eW9mZUNuUVFmbDRH?=
 =?utf-8?B?QjFvVWhMVjIyOHc5eVcvamJBS3ZTd1l0ZjNLdlRHVXc2WEQ3NE9LUlduWjVL?=
 =?utf-8?B?YWFaQ2Y1NGlvdCtBNzZSSysrNjkrV2haRmxuUm9zNlRSOVBvZVF5NzVVdEdV?=
 =?utf-8?B?bmE3enhQVU43TnpXWFJ1MXhmUkM1QmYreFpudXVNU3BoYVdWUml2ZjBQWitz?=
 =?utf-8?B?cWYxRW56UC9OM0p1T1V6VkhqVER3Sm51RDlSMEZJelpPOFlSeDBKbG5JaThM?=
 =?utf-8?B?NFRnSi9KakNVbCtldy95MVRNQ01vTm5Qa1l6Z3FrK3VWdVIyVXlmd0E2UzJT?=
 =?utf-8?B?Y2RyMDdoRmNkVktSdFRYV25CL2dlWXhPT0dvdjN1QXVUbUFRMUQvZTNDQVd5?=
 =?utf-8?B?WE0rZ2xrajQ0ZjhDN0VXVDBnMEtIa3JyUmdxZHRZbnlSRWhtYXg5dEN5S0tj?=
 =?utf-8?B?d2krOUpZejl6TjU4YzE0eGljWGxDQ3RPaDEwN2x5N1FneXdHNzlibWJET1pq?=
 =?utf-8?B?RXNHTmJqUWVRNTc3OHlqRFg2RDlMM2hWQWpHSUFLRVFySTd0elhGZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1921709d-295c-4ed2-d384-08df5cf7a29c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:11:16.6279
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bHXGatLanRXGHj8jyjwDxQmm6ERkuIpGJsPO2Aqp601bWBOmCulbA9+rGrdN6GzJYlPLfd4K1tTtEu/Ocemtzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6146
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 18 Dec 2026 11:11:31 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25442

On 18.12.26 11:51, Felix Moessbauer wrote:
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
>  .../efibootguard/efibootguard_0.22-1+cip.bb   |  5 ++-
>  ...vert-d-Enable-unit-tests-post-trixie.patch | 41 -------------------
>  2 files changed, 4 insertions(+), 42 deletions(-)
>  delete mode 100644 recipes-bsp/efibootguard/files/debian-patches/0002-Revert-d-Enable-unit-tests-post-trixie.patch
> 
> diff --git a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> index 570f42f8..601e12e2 100644
> --- a/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> +++ b/recipes-bsp/efibootguard/efibootguard_0.22-1+cip.bb
> @@ -22,13 +22,16 @@ SRC_URI = " \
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
> +DEB_BUILD_PROFILES += "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME') in ['buster', 'bullseye', 'bookworm', 'trixie'] else ''}"
> +DEB_BUILD_OPTIONS += "${@ 'nocheck' if d.getVar('BASE_DISTRO_CODENAME') in ['buster', 'bullseye', 'bookworm', 'trixie'] else ''}"
> +

We will live with that string long enough to make it worth
de-duplicating it.

Looks good otherwise.

Jan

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

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
