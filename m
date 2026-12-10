Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.38])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24004.1796918085812840157
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 07:54:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=QKnkIcSK;
 spf=pass (domain: siemens.com, ip: 52.101.72.38, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H+d47Fvcmhx7pRMOjHvGFVOsL+Wdt8y5XLpQXvo8f0BkMAg4kCJUpdNvAbThuVLM8akTv75w4/93M2Qc9lope4spvyC6dUuQVzeOxz1FRFqPOfVUYEtahBWIGUUNbSUh1/bhduYtk7Rz7dnPnbiszWzh0zMM4tL4lcrskRhU1y+ydnVkUsQN2zD+Y+DCEz2Ee4QBIzM6boURHNGoo9qnmv7FM/VnZNEQyBtvxnT7Jn2EBZn5SMw8a5MT5eGlEjTu8+LB1NKsx2iSMW9Dux+JV7QhqPmJzgow9c6V7QUTNZXFCA4or4Kjk4CSL6x8Z7AZFxYWHusdq6MtMOEZczZ4iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l85DPoWJcYRe8W999uyA/Kz5P/C/MaMniZ9dv1L3rhI=;
 b=DZB9lE4pbbKaeNTd3Tfvsb5I6ooq/hgF1S0nbGAjkqtF8c/cJEg70poE3hnFde6JrgM6n9dItcSseTtt31of3xHUPKwoQuMo4tO70s1+Q10/WRLbAvcSLpITk+ZnytC/egOABYeRG7x1m44ztA20hvJRDEfS/UPc6vIsuqCSJlYVFPmF6chYl6CjccjuWx+MwjnYSVnfKS8DaY0h13R3mlfXk67M3g2MLIESuOrs7Yg2OY7JW+rV8Pkx0/jKdylmQBkY4aT663MtVFOdF4Qgm+x8veKDlPt63+dqNY8uXuLY+YbXFGH2CNjVskLZVHhyVC5Bh2mppLc4MnoXbMsJ/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l85DPoWJcYRe8W999uyA/Kz5P/C/MaMniZ9dv1L3rhI=;
 b=QKnkIcSK4usIQZufpH3x0qSWKgS9xhGzhConzA5nmk7YX96QL6b3HcJw5pT5Gf+V/Ujz9sWz5AYzIkBpiMTHkYKwoM0+VnuHRigHqE9dumkr7UwGB3TLwN0otSwEr6+JlNnJVW0U3nu1SwMCUdSmR3ihynZnZIsGJ8WbWZKC6OzlskParx6KhR2ZOjpPoSIVxsNtic8WOtCKgqCExRZzVSux2gOvls7c7x93BooHhSwRmBhLdyqTu67QHugFpr18Hfjl02UaYzUT+xCR9UJAopuSPuzEOiJQwF3pl31LKpkpS920RNbbRSyXeqY2YEv1cXsr7XgG5nlfiyy1cNbhuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by GVXPR10MB993945.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Thu, 10 Dec 2026 15:54:40 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:54:40 +0000
Message-ID: <128c89f3-b152-4903-a528-c9d3e9643d49@siemens.com>
Date: Thu, 10 Dec 2026 16:54:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 06/10] tests/templates: install
 packages non-interactively
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-7-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261201141553.379881-7-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0046.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|GVXPR10MB993945:EE_
X-MS-PublicTrafficType: Email
client-request-id: 698280ba-661a-48db-a174-3cf3d3b45690
request-id: 106024e5-37c7-42ea-3439-08df56d5e62c
X-MS-Office365-Filtering-Correlation-Id: 106024e5-37c7-42ea-3439-08df56d5e62c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|55112099003|261021123027099003|56012099006|261102123227099003|261022075727099003|261009223027099003|261022115727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 9BJZIAh68M4nVG5yOQ9dzl4gIbDBta18QxFUcRfDMLC/nUNOnL1YI3NgmmzaoVDRuu8Y+BQmdgaUCire+nWv5cxueOol/gVrOHL16FtjOFVDvTDH3TB5z1gGpIk+lxEhU1BxdDTkRTQXlTIRSRrRKFIVl1Gm+UfLA7TqzE8bF8UNyPSfKxMYAwnjPCB0+2rlMuhAIloZJA0s8dGz/ZOT3XREe8d1kyPTYbFdVZlt92mL/+zR6qNoYFJ6tYOJubgpGNB17XM/+4qTbiMjUwuLpi74aXUP4IA0Ghtn4wojqpMnB7LRAO1xa4qT0V4gpqkRcVcsYgKf6UqoiWMszT6llzzVwY7iZ7g3fFCmgVX5hh5KKeCDQGfwjhwjGZ0eJlcunRb0gw/y8lWmXzVc9GCtNEYtEam6wdE9Q/U0nLJQoPhi8uz45b6TSAkJukMGy7jgyH3XoUhe6iFsE0eAujNlhxNsKsqrg/hnDVzFUB69zQh6OanKSrtC9tSedF/3MupnTABvNmTRiquPnIGUWQxai4UpJbb8O+2e5LTnH3LO/xPuMD/0DtXUxnhywXF4ndu2KD6LNSjWtns5zuULlaUe3N53giCz79CQiGD43WLh2+p90jwyUeCOm39oHH6SUIJMBDnULjN3Kb9gx7+aNT98At2WregYiDImx7CovHpJU/A=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(55112099003)(261021123027099003)(56012099006)(261102123227099003)(261022075727099003)(261009223027099003)(261022115727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnRpNTE3Ung2Z2ZWcmtjd1ZSWnB6L1ovbmNGMmVLR2lNRFlzaTYrVHJiUThO?=
 =?utf-8?B?bUFsb2FtUFlmNmNBU2hlZUpiRFUzdnNUdlMyTFczaC82TTk5YmFYOFoyREhO?=
 =?utf-8?B?QlFQalZxSDNnZ3VCcEFiQnludVhRcW5zMm1LbkdodVptbldDZm81dlVsM1dP?=
 =?utf-8?B?Q2lXWG1OaWZ6UnRsc3VOOXVTTlBsSEtnanA1QzF2NkZsTThpbDVlN0NtajF2?=
 =?utf-8?B?M0hBL3QxcnBrYkRtL0Q1SlFwWlhpYTRIL0tiRTE1dXlYTFE5SVZFTWNzNjV2?=
 =?utf-8?B?VVFPTUhJNTF3N2VBTUVwSnVGa1BPZGQ5VHI4UkJabWh0eXJ3MG5UYzhXOHFX?=
 =?utf-8?B?NWY3S0VJRUlWdGdyeGZ6blovTFlXTUJCUndRcEhpUERDMDkxWVJXdkNVNXpT?=
 =?utf-8?B?bDZsL0RLRktxWFRPTThCaTVGakx4VDNoNW9hSm5UTVQ4K1Fhbm04aVNaZUdF?=
 =?utf-8?B?a1IyYVVqSFBwdUR3UFpSYUpudEh5ZmgrMm51LzZFNjBzZjh6cVRvVkFtWDlY?=
 =?utf-8?B?Vm9hbUF1Ynk3RS9qTFp1WUJQeTBnOVI5WXFzUGkrdHdBM3p1YmZYSGw4cHBZ?=
 =?utf-8?B?MncraXN2bVpjY3FhbUw0RjgxS0Rpa3BCK3RwSVdHOE5vdk5RMXZ0UVQreWda?=
 =?utf-8?B?SERxTjlvRmhkcERxbDhhNWE0Yk9EcHJLQlUyT25UaTNpbTNlcUttaWcrWGh2?=
 =?utf-8?B?aHNEZ2pRU1ZvMXYzeDdMcHp2WUxUemVKNHVqTWdLeEd1OXhJMFV2SXZWbTJn?=
 =?utf-8?B?d2hQMks2VWhERUJYRVdpQy9lRlFZNXRQZDB5RmpxbHlJSHNxTkNuTXMxa0tl?=
 =?utf-8?B?OVNmMjZ0UzVGK3p4d2dzSElRbUpLenk4RUlrZFpXaFZaVVhpdHZubDNxWEN1?=
 =?utf-8?B?WDY2VkU1a2VsMXhZeXFLaUFSdTFJYVQwSTEzMU1pay9hM3JIaXpiZUszNnUy?=
 =?utf-8?B?cHRYanFTQzJpL1d0Tk9CY2ZTbTJtNmNCQVFRL3UxY3pBSHNFNzhUSXplMzVS?=
 =?utf-8?B?YnBEWjE2dUg3aWdXazlFL3hZL0ZGRzVsUkdzZ0R6QWdLK2I0SmRhcWtpVjhH?=
 =?utf-8?B?eUV4NzE5bWhFOUsvMC92NkJKZSsvNDhvZXEwUEpFQU9KOFNod3REb0F1aEll?=
 =?utf-8?B?ODlMdlAxOGJvS2p1N21qOENkelJVZnp1YnA5N0taUjBvTlpPRVdQNUZWUy8r?=
 =?utf-8?B?RmR6d0UyYkltMTk2VHpQSURCMEdLVjZ3NGY5V3NuaTM4SjR4a3dZZnN0UmNl?=
 =?utf-8?B?cGdkOE15ajFFNmdhaWd3NlRFSUdKR052TXVST3lVeGsxWktKc3lFOFp1b3Va?=
 =?utf-8?B?UmVkVkQ1Z2tzNDFYU1h2Mlp6L3lSMHdjWlhPL0RQZDlkMEZBY044VHA1dEF6?=
 =?utf-8?B?d0YreE1zMjNHTnliYythTGV6WG55Wi9VKzlKSlF0YTVhQi9uaG04NzNKZGll?=
 =?utf-8?B?NFJubGpXU0NNajRscnZWZUdlYkRzVW5sMXRLRFZaUDN4eXhDR2I0SE9OTjky?=
 =?utf-8?B?cXhxMUpvcmZUcVJTRTQvMGUxUTI3bWxYcnVXa3FIQSszVVk1MS82ZG9IczBG?=
 =?utf-8?B?S1ByaGVoYmRKVllaYlU0UDJIQzFpaWpUVWt4enZTbDc1WnhnQWt2Z2pQOEZz?=
 =?utf-8?B?dGMxMXorcWVqOXo2RC9PcGltcGxNZmxwa01CcHRieG9BZW5FOVlEMXJLbktS?=
 =?utf-8?B?VkJ4TU84V2cxTmdQZlNZTWV3bjg4NUQxcWNOYUkzbXNuSjRjd2tkeUVLbWFC?=
 =?utf-8?B?S1gzWVl1YVhSUXh1T0h6S00vTnVPelFidE0yNmVGMXRsblBkbkhOeHdRSWpG?=
 =?utf-8?B?QnY3VHN2SEhnWEMwekVYKzhIUjNJWHFLRk4rbnRhdVhCcFB4Nmc3VkF6MVJ5?=
 =?utf-8?B?eGdpSVRPUlU5UWRHRlhMUVlkNzBxSFFFaUgzWHVFNFNZazBkZ1JIVnAxenFT?=
 =?utf-8?B?Q3JWWXhhenpjd1lUbk9xOXRzSGdONkFJOUF1WlUyMER1R0NPS1lxV3dhVlpU?=
 =?utf-8?B?bVFoRm9pVEFyRFJ1eFMwWFhSMDNoT2RJMjdWUDhOWEowK2ZRZkQ1dnVkVjZx?=
 =?utf-8?B?VjVZTHpldGdaZ0d2VzNFWTc0L1VIVVBKTmpjeDh2VkJhV1dDbWs3SVZBaDhT?=
 =?utf-8?B?bWZBbWdlVHFZUnd3U0lJVm9lQUEwYnlDZmt2aGd4WGFjRm5GUm9OZFd2UTVL?=
 =?utf-8?B?RHFQWFAvVjZ0RXRBb2JsbUl0QWxpSVdoa1Evcktxd0Z6ZkR1dXp3NWNWVFNS?=
 =?utf-8?B?RDhMY01vQzRpbVlBR0NRN1lDNUJMS0VyMnJWUlgvVmYvb1RNN0gwSExwWVFF?=
 =?utf-8?B?QW1SRDhWeEkrcm1wcXNqWWVpcklRc0ZUZVlrWVdrMDhnVU1KR1N1Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 106024e5-37c7-42ea-3439-08df56d5e62c
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:54:40.0394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0EAGdu3l46VieKfbT7W2MHMyBMQ63LUH40YsFEKH9pxii5SR5tUAU3uwBCV99CNg9rEfPFwvkMnc33U8OoAs9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB993945
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 15:54:50 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25328

On 01.12.26 15:15, Quirin Gylstorff wrote:
> The negative secure boot tests install fdisk, guestfish and sbsigntool
> on the LAVA worker with 'apt install'. apt warns that its command line
> interface is not stable, and a package that asks a debconf question
> would block the job until it times out.
> 
> Use 'DEBIAN_FRONTEND=noninteractive apt-get install -y' instead.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  tests/templates/secureboot_corrupt_rootfs_steps.yml      | 2 +-
>  tests/templates/secureboot_unsigned_bootloader_steps.yml | 2 +-
>  tests/templates/secureboot_unsigned_kernel_steps.yml     | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/tests/templates/secureboot_corrupt_rootfs_steps.yml b/tests/templates/secureboot_corrupt_rootfs_steps.yml
> index 5c47b306..bee40cde 100644
> --- a/tests/templates/secureboot_corrupt_rootfs_steps.yml
> +++ b/tests/templates/secureboot_corrupt_rootfs_steps.yml
> @@ -2,7 +2,7 @@
>  # SPDX-License-Identifier: MIT
>  #
>            - "apt-get update"
> -          - "apt install -y fdisk"
> +          - "DEBIAN_FRONTEND=noninteractive apt-get install -y fdisk"
>            - "rootfs_start_sector=$(fdisk -l -o Name,Start cip-core-image-security-cip-core-#distribution#-#architecture#.wic | awk -v name=systema '$0 ~ name {print $2}')"
>            - "rootfs_start=$((${rootfs_start_sector} * 512))"
>            # The value 96 is squashfs superblock header size, so skip header and corrupt the data after that.
> diff --git a/tests/templates/secureboot_unsigned_bootloader_steps.yml b/tests/templates/secureboot_unsigned_bootloader_steps.yml
> index f4f4043a..a7897cb5 100644
> --- a/tests/templates/secureboot_unsigned_bootloader_steps.yml
> +++ b/tests/templates/secureboot_unsigned_bootloader_steps.yml
> @@ -2,7 +2,7 @@
>  # SPDX-License-Identifier: MIT
>  #
>            - "apt-get update"
> -          - "apt install --yes guestfish sbsigntool"
> +          - "DEBIAN_FRONTEND=noninteractive apt-get install -y guestfish sbsigntool"
>            - "guestfish add cip-core-image-security-cip-core-#distribution#-#architecture#.wic : run : mount /dev/sda1 / : copy-out /EFI/BOOT/bootx64.efi ."
>            - "sbverify --list bootx64.efi"
>            - "sbattach --remove bootx64.efi"
> diff --git a/tests/templates/secureboot_unsigned_kernel_steps.yml b/tests/templates/secureboot_unsigned_kernel_steps.yml
> index 6ab334a1..ebc02b1f 100644
> --- a/tests/templates/secureboot_unsigned_kernel_steps.yml
> +++ b/tests/templates/secureboot_unsigned_kernel_steps.yml
> @@ -2,7 +2,7 @@
>  # SPDX-License-Identifier: MIT
>  #
>            - "apt-get update"
> -          - "apt install --yes guestfish sbsigntool"
> +          - "DEBIAN_FRONTEND=noninteractive apt-get install -y guestfish sbsigntool"
>            - "guestfish add cip-core-image-security-cip-core-#distribution#-#architecture#.wic : run : mount /dev/sda2 / : copy-out /linux.efi ."
>            - "sbverify --list linux.efi"
>            - "sbattach --remove linux.efi"

Thanks, applied as fix already.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
