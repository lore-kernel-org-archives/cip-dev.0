Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.63])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2209.1797443695236371774
 for <cip-dev@lists.cip-project.org>;
 Wed, 16 Dec 2026 09:54:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=IA0CK56v;
 spf=pass (domain: siemens.com, ip: 52.101.83.63, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nv1TGZIsjbWFtzjHNfHEm/QZdMNhJhKwrQnUxEGuYOEcLRpj9AE7DH9U46nsjBzirjvuQ6eq17TdIzUZmZVgyfoTtooFn1sele2hQ5Hih6Ie6dXbbjJtJPkcHekMvfr9PfhLOnKkUt/1F+riiFcEn8E67wgW6t6V+vpI7H8X5sf+hDqY6ylEBcOwvLbUr2eEy6y7mFDaU6BvDEiXEYXpgLrDIsK/5zw2+C7zJiJEAQ7DdA62orl0y1gxp5Vwa41eepub6timp/pDAB56BKNmook7PeRqYiYDwdVE8ciOrqsfkLCr8jZejWw71GQt9w/ETrhYZfqG1d4sNJpBKfio+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8QXcMtKHS6lxM8XFu1qHK3hUZhk4j+Pu6RRC2Sjpdo4=;
 b=h9XJ9POjNypmqFWtvNZ1IqSMEe85J+JNQgaT4g+YodPg6I17jrCzdIzG17AMdt6hs3gSq/Q23ZpSQj14XM9B6XsS+mj63JiSzYDij3Ou/rM9JV3HX+yncsfRxmpnNEdQnbLNJ9PwoDB+XOUzIumYhwPC4YGBJZIKwBl0DFYufA0Qk+XW619jVn3vrI9Kr9JFfy5Jf3gkw+aIzXhzu61ab7uBQTXDVz5Md6AOiE8+JEJsJlvdmBtZQGTn3V28/B2+0z2E+Rt+R6SWac8NcqPRTTK13iadSt8PH7qoOcrDaJELBf+sslmygONcCpSuIaZP/w3e0H84mkY6IdVynYj9Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8QXcMtKHS6lxM8XFu1qHK3hUZhk4j+Pu6RRC2Sjpdo4=;
 b=IA0CK56vt1nTpxUdrLwLFtmczVd/BiEPOPzPE3l4+3FXlxoqZ15oO1Wl5bO8Rd8f8WBjoldMGmfxTpKNWLlmAIsyMjWWn92Md+xF/VEwu3a3LjqAcsgpoeucbe133Ps9PfhTkOZYdanSC7Mxua4DmhWqaoDnz/BL75yxTMqlvpF228wTfUge+nWLWb5voRc5cnOSWG9GZwqtGR8cQN1Sn4RxNGGK90m4g+pfFZAJdX+8dTGz5SnXzJj8Sn2R2+aCgwzJy4POpHJ3+TOjs6s/PkwoTd1VNHzWhhIR5DSpqIncJHvRLalDZx3v+JxKIzpbl12jIwU92dvivqGwvZEX2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS1PR10MB5338.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 16 Dec 2026 17:54:50 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 17:54:50 +0000
Message-ID: <520165ab-0626-4ef7-9724-ea0eb4e5822d@siemens.com>
Date: Wed, 16 Dec 2026 18:54:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][RFC] Check for sign_script with exec_cmd
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
References: <20261210140328.3082789-1-quirin.gylstorff@siemens.com>
Content-Language: en-US
From: Jan Kiszka <jan.kiszka@siemens.com>
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261210140328.3082789-1-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0024.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS1PR10MB5338:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1206af5d-608f-4b19-9dcf-dd43d8f97661
request-id: 9044a68e-9b1e-4683-d077-08df5b9dae53
X-MS-Office365-Filtering-Correlation-Id: 9044a68e-9b1e-4683-d077-08df5b9dae53
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|56012099006|5023799004|261009223027099003|6133799003|18002099003|22082099003|55112099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|261022115727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ntUOG/BkMSnHt/VKc1H7jNMLqEkSEvN4sNZRTnVKUdijTcQs9WBgsh4WxCKNwwXo19BsC+OQx7OQ/5Bvg4ooV2zjlSYlnOhNrRF19S/1L/auFQUqeskGrpTEBbiFGcJXEQL6VMXMHfRZ0QAm5+xLltXHnK/RfEJSIlIe1PEGV99d/1PZY1zr4u8K8F4BO8rqSb/4JI5IIoWgRoMKKRde8op+sOQ5HJ0DjSteIH9C+NZnvkaz2SyLs0iOA7TFCI6jqKUBZkFM/mjMOwHDWizZyWPAarfnRiPAeExPWVONzr6dyJSJqS1csy5rkAPr64jeRV4BiiHEt/YTK+wzxunFvu/417gBRGYBYDLzID26bbWJonnFNsh3YrUVbgBhIkCrp5r9d4+B3rJPLsMvMAGqXp42wkN/aQDBPUOYrwDPfC6rZkOK0QF/BKI4w9/Ie5152wiiupW2rOIZAYYZ71IUiHpGM+9ofnKyXwXdwSNEcGbD/cAp5uTzM99YwNuZ5S7STeFJvD4zrpkHdXxCkoBXJUM9GzysDt4eIw1YRvve4Eetsm3Cu+4gCRr1qGTbBTgLj97fJdf3uwp85u/T4phOWjUsA4ysu+NFvOnnberd7PuRT1vPytyIxBzqCaEICuZze6OGxDIt9ybFY/h5C2VXT5T3CZwDZnYVtkB3C3FTmgs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(261009223027099003)(6133799003)(18002099003)(22082099003)(55112099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022115727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUhrUTZacjFOS1lmV1RDODMvYnBDUUZ6K29zVmIydEc2LzFRS0VaaHlOVnRG?=
 =?utf-8?B?TzVidDUwdFI5eTJmdzlobHNtMU1qclBNRzRQSGl4UnVBVFAraHRkQW11REli?=
 =?utf-8?B?N1ZsZnN0UkRsTThqQU1ncnZlZHNITlZzTHNkb0hoYklRVXRlV05oeVlSUExB?=
 =?utf-8?B?dFpuTVJuVDNGNjl2UmdjUll0VTU2SmluM2JLUkwwLy9TVHpJajdJM0RVNFYz?=
 =?utf-8?B?ait0aHI2OTRqU2hKWjdXd1ZXdmVFRTQ5ajlyWndQbmNlNTdmekIyajR6aHVh?=
 =?utf-8?B?WFJKVGdyMWorZlRHOTlXQ0cvL0I1ZCtLeGh2ZnY5UEw3M243ckRkdXlCTG96?=
 =?utf-8?B?elJqTndCVWcrYnJ1Q2VjNmRQTW1vbmI0NWd0S3RBVDhmUmRNQTJFSGIxZzRx?=
 =?utf-8?B?VEdvLy9heUplZDZzMEdydTY5cGFxYU9xcEFGeXUzS2hJYnh0Yjkxc1ZUanVj?=
 =?utf-8?B?aHUxajQ1OXoyVU4xUFRIbTkxS0VMUFZDQS9CWlJYZUVCc0RjUjNDRm9Ia05I?=
 =?utf-8?B?Y2kwN2JIeHc4eEkzbUloUmZJZHFtWVhLVjRrb2VJV0hvcVNlMi92KzBBbXp2?=
 =?utf-8?B?YUZnNDZNZzJXNUUrVlN6MU0vcGxkTFprem1FUzFGaXRhL1Vublo5OXdyYkh6?=
 =?utf-8?B?N1I3TkhlQU5hUGI0VktCV3p6VVg0ZTBCOFJUU1JwbnF1bmt4dElPOVpRb251?=
 =?utf-8?B?SXQvY1VtMUhtWkh3a1NHZmZoUHJsYktLTnJVUVYwSDAzQW9zSFM4c0s2OHRL?=
 =?utf-8?B?Q3Z1QWxNeGtYMDdjbVFXYUNEdFB1ZytsYTYrT2QzRG5VbTN6MVptRWZiZWlt?=
 =?utf-8?B?VDJBVGNQSUtibjZ0RE5uRXV5RDZ4SlE2OFVpN0hTTWk3VXBwcXBseUFOZWQw?=
 =?utf-8?B?NTk0T3JyZ1kzL0F4QU1XOUcrQmRnbDJIc1V4OEp5MWUxU0NZOXhwN05Nd2RK?=
 =?utf-8?B?dnRtUEQ0aG5xVElWb1ZqZVJCWlJHaXlUZXc0R3Z4akNvZktxeUxMUnRVZ2l6?=
 =?utf-8?B?Z1k1YmpHZ1liVHBTZk9rdFBLQ1lUaEFoc2V4d3ljak4zRXpxMWZUYW5QS1p0?=
 =?utf-8?B?VnZPU2NkaTZrTGlTbFY3SUJGdkFPTDY4K0wwczJYdlJoNWxZajBUUlJZYzNa?=
 =?utf-8?B?Tnd1eFVkRzI1YlZ3RGkxS1R0YlhtRmxMUkhnd09FdG1zbXBEWmF5MGk4bW00?=
 =?utf-8?B?bnNiSWdRUjNleU5lSnFUazRkMmdKOFIvR1RPWEo0NnpjNWVSbGM2S1h6YUZ5?=
 =?utf-8?B?bXRDZEJQYnVrMU8rRVpCUWZhckdBMkV5WEVWdC9icXJkQmUzTElVZEF2Vkdk?=
 =?utf-8?B?Z0t4dVA5QnpRcG80N08vcUI5WllQWlpoVURyak9ENStKOHF6T2txaklCRUhp?=
 =?utf-8?B?UGpzd1FXTEZzWEc4RWRjNVBJTGlEYjhMTHZWN2Njekl6QTdwQ2FQTTlhTnZF?=
 =?utf-8?B?bEZqcXVDZ215azlaWVhYSXYwVGNpSEVUNVBSSldSdS8xaHhqRWhhTzlOR1Nu?=
 =?utf-8?B?a3N4UW4yc0xUbHdqK0JLQ1hYejBrMVAxY1QvUGhaakorVDdFa1N5ZGQvY3F3?=
 =?utf-8?B?cTdDMzVpYUNqdEdwTVhvbzZ4TnZibmhaU0FVRHpscnV2Y2Z1cDM4d2NSUzdJ?=
 =?utf-8?B?dHd6dDJVRGdFWnNpbVBjclQycU5uS3o5aWE4RUJsSVhhajlZWmdGeHcxUVBI?=
 =?utf-8?B?d2d4UnY3cmQzZm03KzlVcXdEb2FjNHZqMmw0cnB1T3hVcEFya1R3Qmtzbklk?=
 =?utf-8?B?VGkxYVNvQURLcVhiVDB4eUtCd0ttSWYyeVdIR2IzbFNPTW9HOVh5SEZrZkdU?=
 =?utf-8?B?WFNDb3E2SWhYWHNTODhabWV3bVVUYVB0LzZ0bzJCUHExSml1MkVyaHpGOUxB?=
 =?utf-8?B?ek1LVUlQdlQ0MGh5MFV2dU9aZDJrazFQYjB6ZVZ0WkgvdnNzWThXbTl1dlla?=
 =?utf-8?B?VlNsRHg0MFlRUktqZitFL1hEODJ5NVpQU3l0SnR2WGRzZHNVYXJzVlg0TXNU?=
 =?utf-8?B?TDNCWVh3VGxIY29PSVdzNzNZNStTMjJscHZ5d3hLU1dvcFlOOTFoNm5Fa0Vk?=
 =?utf-8?B?a2pTTDhSS3Z3TEtvSnhmcldONUdTOGhxYWE1Q2twR21FdjArOXNHYUdwVWZI?=
 =?utf-8?B?Qk03V3RFNmRCNVhDbGt2MWFHbzdUeHhoUm8wSUVabVkwWjNuaWdtZk5oSkE2?=
 =?utf-8?B?U244dllCdm1ucUdkZ2Fldkx5NXBSZDVPbGVNeW9BRmZuVnB0aEF5ck9oLys2?=
 =?utf-8?B?QUJwdnlnN0g5YVhaMjBDbGNRTzM0djd2ZjA2M1ZoL0s3OU9vcmRtY3g1eDJP?=
 =?utf-8?B?OFU2SDlJN1p3WDlwQ29tVUtFZitCSGtUdmlubGdVckZ5Z2RpZERuUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9044a68e-9b1e-4683-d077-08df5b9dae53
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:54:50.3470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2/x+CPPU1NB9pTvwuewLVCHIsZE5zZ8f24CKaqL/DPGO5vF82+ZezjnONqrDl13fJYPUyq4tXREUOQXfgIhWLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5338
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 16 Dec 2026 17:54:58 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25429

On 10.12.26 15:03, Quirin Gylstorff wrote:
> This is in preparation for moving wic to the host as os.path does
> not check the native rootfs and therefore the following error occurs:
> 
> | INFO: Creating image(s)...
> |
> | ERROR: Could not find script /usr/bin/sign_secure_image.sh
> ERROR: Task (/work/build/../../repo/recipes-core/images/cip-core-image-security.bb:do_image_wic) failed with exit code '1'
> NOTE: Tasks Summary: Attempted 370 tasks of which 312 didn't need to be rerun and 1 failed.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  scripts/lib/wic/plugins/source/efibootguard-boot.py | 12 ++++++++----
>  scripts/lib/wic/plugins/source/efibootguard-efi.py  | 11 +++++++----
>  2 files changed, 15 insertions(+), 8 deletions(-)
> 
> diff --git a/scripts/lib/wic/plugins/source/efibootguard-boot.py b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> index 33ca8db8..6f0d6b33 100644
> --- a/scripts/lib/wic/plugins/source/efibootguard-boot.py
> +++ b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> @@ -347,7 +347,13 @@ class EfibootguardBootPlugin(SourcePlugin):
>      @classmethod
>      def _sign_file(cls, signee, source_params):
>          sign_script = source_params.get("signwith")
> -        if sign_script and os.path.exists(sign_script):
> +        if sign_script:
> +            try:
> +                check_for_sign_script_cmd = f"test -f {sign_script}"
> +                exec_cmd(check_for_sign_script_cmd, as_shell=True)

exec_cmd ensures that we are running in the right environment, today as
well as tomorrow (with external wic)?

> +            except WicError:
> +                msger.error("Could not find script %s", sign_script)
> +                exit(1)
>              msger.info("sign with script %s", sign_script)
>              orig_signee = signee + ".unsigned"
>              os.rename(signee, orig_signee)
> @@ -355,6 +361,4 @@ class EfibootguardBootPlugin(SourcePlugin):
>                  .format(sign_script=sign_script, orig_signee=orig_signee,
>                          signee=signee)
>              exec_cmd(sign_cmd)
> -        elif sign_script and not os.path.exists(sign_script):
> -            msger.error("Could not find script %s", sign_script)
> -            exit(1)
> +

Stray newline at EOF.

> diff --git a/scripts/lib/wic/plugins/source/efibootguard-efi.py b/scripts/lib/wic/plugins/source/efibootguard-efi.py
> index f84c61a7..fa2f5028 100644
> --- a/scripts/lib/wic/plugins/source/efibootguard-efi.py
> +++ b/scripts/lib/wic/plugins/source/efibootguard-efi.py
> @@ -168,7 +168,13 @@ class EfibootguardEFIPlugin(SourcePlugin):
>      @classmethod
>      def _sign_file(cls, name, signee, cr_workdir, source_params):
>          sign_script = source_params.get("signwith")
> -        if sign_script and os.path.exists(sign_script):
> +        if sign_script:
> +            try:
> +                check_for_sign_script_cmd = f"test -f {sign_script}"
> +                exec_cmd(check_for_sign_script_cmd, as_shell=True)
> +            except WicError:
> +                msger.error("Could not find script %s", sign_script)
> +                exit(1)
>              work_name = name.replace(".efi", ".signed.efi")
>              sign_cmd = "{sign_script} {signee} \
>              {cr_workdir}/{work_name}".format(sign_script=sign_script,
> @@ -176,9 +182,6 @@ class EfibootguardEFIPlugin(SourcePlugin):
>                                               cr_workdir=cr_workdir,
>                                               work_name=work_name)
>              exec_cmd(sign_cmd)
> -        elif sign_script and not os.path.exists(sign_script):
> -            msger.error("Could not find script %s", sign_script)
> -            exit(1)
>          else:
>              # if we do nothing copy the signee to the work directory
>              work_name = name

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
