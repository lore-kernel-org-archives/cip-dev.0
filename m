Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.26130.1796923049435364333
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:17:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Xz09Wg59;
 spf=pass (domain: siemens.com, ip: 40.107.162.17, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSc8L0GuB8vDb79xprUzYBFhKaJZDQ/8hWX/3qxqQPEFQlTLwf0qDD3CuA2tqHhhKEFd0oYr1Tm4RDYkqsycvF7p7rR4wtp/1lDqpPeIiMXoVGtYLlLvsWvIBnZ+QUI2LsvH1idB8CrlwmjlgBq0I1JzRPVXKcY79Y0mql3Q3/FwTYK5b6UGVeeDU2hcCNjBfgGqgZkFADHYnwKlBgjJeVx9czs4GyFwQE8w5IHQu9/FGTfDhe5Q+WsF9Zy2ySiP5SKpGNWFK/5EWE956CZ3HvzG9drmuuR/wGNgL+qPIgUwdI9sm+LPqRp4NXIydakbUhpqRdT6o9HQUChxQIWXdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y+eii1DpKLY3VnsHLCC7C4XMs/d23a/8vm1P6ymObkk=;
 b=oGUTVlD8VBKXbAAdQt37w4nWV5NFLrw7wN9mAx0y8D7xynBNIffQY8C1omOh2OeB4f7DUy6ctWNIvEpMII6p2b+9ifzlWhtoRNQiHPI+u7nYGGhJ7B2bhYWqUhQd2IkCPy7FBwOiwSXT6kkcECRcYtll8zTfzocq6ctVZAjnZsCdAmfPw1CaxUom9NX87wjJCMYY67dSskWEfeVTNUJa1nqWYHXShysoMsnAzmVC7gpVtgzRNUJUpH02Kpab0ZssWPpYhZhM9PfDSn+u4lpOsHLuB0mSTyl78vg5nrneZ4dVafFYZfhZuCKHvqaUhVaRARRK4uR2aND7+kCcqbh40A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y+eii1DpKLY3VnsHLCC7C4XMs/d23a/8vm1P6ymObkk=;
 b=Xz09Wg59vMoG/w4ONmwjwjfjIFuzZAiMoZ4+SLg/wjzCRNvM8fQMXr3vyueaVvtyhJjK76IlFj/ozmHDvTLA1Q93lZZZSu3Ha5phd8Y3SVFZjzmYpEjrr048dYc9L1KBZab/dr1Dv4nokxdxS/53dwdOAfZcgMyANUsEfhS/IbMrH/UOUTi0Lt0HWduoJTt7BOT2SiAexQhhR2KvdMIcg5km02YmQ53osXdIhjBKT29A7hYH81pbV+LdGBJ/JlAc4TXQEPyDFnSBTzaqQfF3tmVyrx6Xqjx+X2Cb7uYYYj5lRt7UBs+lLzOa2vj99ZJD9MK/ezHOEPZ6SvNN1Q36Yg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PAVPR10MB7092.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 17:17:25 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:17:25 +0000
Message-ID: <7a1de473-0888-4f22-b8da-6f9514f72d78@siemens.com>
Date: Thu, 10 Dec 2026 18:17:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 21/21] qemu-arm64: double the crypt
 setup timeout
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-22-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-22-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN0PR04CA0045.namprd04.prod.outlook.com
 (2603:10b6:408:e8::20) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PAVPR10MB7092:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4d344572-51ae-459b-a403-36aed7323d56
request-id: 04816fab-1f4c-4bcd-528d-08df56e175cf
X-MS-Office365-Filtering-Correlation-Id: 04816fab-1f4c-4bcd-528d-08df56e175cf
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|55112099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: FsrROt3DrwuGTxWbxCvkFSjnZVNvg1grXOhYdLssgBqxNWy/FY2tlIgahjvD+RCkrQhus8vgOqc6vFD55oEh5l9T5HyL+9gBTa8fmGWg4s7VonGKNtgjpwTOLS1BW//sTnuNIE0kqg3tMcaQFMxIFKioeE1B79SfraaN+vZh+yIiQz2i1ajVwl+868LoSqeTTZudAny36xojIQjyIjPW7kcYC+1nshOkH4cRVZy4X/ZjxxXKmuZX9lKDM61/aJOY4vFnagreUFDgDKp+kK5AYLp0/VZo7yPJYjXlejL5Ifd4u42SY8SkZMTzIRLv3FlFzv0swAKcUG/3gZsrobFHINor7EWJsu2c//ZrUWDkYLuzPsDvZi518w3zi9JJsUoK/jd0L8VJ6BNh3iFWZUv/fiTVk9gcua/cqihea8PJA0lCNXr0fjqzSVwPk3wOmNDd3M/hpenI68codGqjRT68Fg480KeKZ0zmXUnuv4NEoZ4xwFNWCYZyrK8leNTTJv3ispb3mG3l4d1H8iDTQ1hQuX6ZIOm4MoAci7mJx0+jVQ9lleukXtRyyYmqDOa+f62vewq9FfIztI1DvyVMuXqliCcHpkxeySRM0pEG4lvHl/6xkKIINZl3MlNrbqrgyvltdVdzfDNOyW4AkH3HtFprOtmryOokwc2ShbTme0xbcns=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wno2emtLZlhHYVAwWFFJcGlaOFEyQTNhN09mcmdIcXNLOG9NQmtQTVdER2lQ?=
 =?utf-8?B?WjR6ZDhxV0d3K3FsR2pKY2cwdzBMZzhQQld2eEdSTnRuSlEyMFlNNE5nMlkw?=
 =?utf-8?B?SWhDQjVVRUlMN2hsbGpXMDFDdkFNbUVIcUJNdGdEbmhicGZpU054ZGhFVytC?=
 =?utf-8?B?K00wUHhubCsxaFY3cWhGR3lNYVZ1UjVwc20yTXRnWmZkaXZ0RUFWMnMvZTZ3?=
 =?utf-8?B?U3V1dnVCU3J4MU51WlFpZUpBMVgxd05sRjB6dkE0RUVnZmxSK3NMWHZKcXJK?=
 =?utf-8?B?VjdTeURLQk5XaU8xZkF0WUFDTDVVK1ZyckxkdVYwd0NmOWxzaWtZQzNSMzJX?=
 =?utf-8?B?S0UzSzY1S0lhNFRzVmVTR3ZOZFI2MC9oMUxST0ZBbVUrdWJ5amhFS3FUVHJI?=
 =?utf-8?B?QjFDZkpwY3hiM1hBR2xMcEI3R3M0NDBuSGZIVzlLbEdKQzg4RS9rT3c4R1BO?=
 =?utf-8?B?RDJJc2s4REdFTmlPUHUzMnp6Ym9xcDMxSXBSR2E3SUhzWllvWWFUV0VKME12?=
 =?utf-8?B?bTVHaXR6UHNVNFVQdklpN2NvNFN4SVR4eGVqYTMzNmVkTkJsc29CSDZzZmty?=
 =?utf-8?B?WkhxOHByL3gyZ21XUkZrNENBOVpsaDVVbmlxRnRQZWcvR0hmeXFZOVBLdGlM?=
 =?utf-8?B?YVBEVmMvMmJNRm5qSlZ6SFpDOHpiV2xEVkhWMlRaZXVIdDYyK1RaNGtkTUhO?=
 =?utf-8?B?WTEzUFBDYVBaajZrbzk2b0VBUlBaa00zUkFWU1lwVnBZZExWSW5YcmFSL3VU?=
 =?utf-8?B?Tk4vMHlyd21vZmVnTU9LUjJyTVNFZ3praWdFL3JBTWp1cUlXK3ZvYmVvQy9I?=
 =?utf-8?B?clhRdW11YzdTU2cvMDUwS25ReDUvKzRkRXVORTVYZndub056TElyS0lXYkZH?=
 =?utf-8?B?WGlkeXVRVGx1WHp6SlRja2gyQ0RkVEIwcGE4S2N5UG9qamNwYmloK2Mwem5M?=
 =?utf-8?B?Z0dUV2s0eTR4SGc0ZzJjUTlRbUl1Y3pHMllVblZFcGd3TWhZM1g4VFI4c3FQ?=
 =?utf-8?B?MzZtTWJKSFNqWWkySWc5ajIrMjVXTnB0S3NWUFN2OXQ4MnBQTGdJRXVWbE9W?=
 =?utf-8?B?c0l4a1dHN3V4ZEVlNnhoN3dFeFFtcG4zNitYaXM4b2pLUlZZY1dFMGl1VDBK?=
 =?utf-8?B?RHk0dnVsUXVVM2ZOTk9UMkV2VnI0TGU0K3dUNllMNFYwSlZJQ29lZ1laV0Zj?=
 =?utf-8?B?dnMwRVpxRGw0RUhLVjR2UkxWaE9FUHAvU21PemdZYkFTMkwxOUtOdnMyUHpz?=
 =?utf-8?B?Tm5NdG5mUWZhS1BaS3MyRUNZR08zSUhYemxaa3V6a1RkdGhNZ3BMb3h3MTRG?=
 =?utf-8?B?YS9ZMUljQ1JHaFMrVkVUM0RiUllWSDZGd1NFNm9SS2MxQy9VaDIwN2hSUkZJ?=
 =?utf-8?B?SzlqWHdmU2NEcSsyYlV6aHRYT1MrN3ZxVFhvSnpDT2xPbDZHeEY0Y1hKdERN?=
 =?utf-8?B?ZE53bXBCM2Jvd2diTGZONzJ0NVJZNHlyQUhLT3BwclpKUzd2MmtuSE8xZ2Vl?=
 =?utf-8?B?dlpJRldSQ2RTQjJOMlJhclNiTXgwODg3d200UjBiRHljQ2hPamF4RTZKQUZ3?=
 =?utf-8?B?cjBIcVlta2FVOUk3S1l3OEY0djJkMXYxRGlGTFNhdGk5UWtOWkZEOUIzSjdD?=
 =?utf-8?B?cDBhS0U0aFlKTW9uTiszb0dtamgvMElzOHczY3crSFdicTFKZ2xhK1BSanV4?=
 =?utf-8?B?TmV2eUk3TmpCOVUyQkFTNWdDQnF0U3d3SmptdWJHNHpGMGpMaFJ5b2ZGdFZv?=
 =?utf-8?B?VFBTdnVEYlYvWTh2OUhQbXh2YytPWXd0VlAzNTBKcDJNZklGdGFsRFVaa2ZE?=
 =?utf-8?B?enJzRVBMWkM2UGI1RmhOU1V5a0FEN1FTNThieThuQzZRVTJQN0tPcnI4TzFn?=
 =?utf-8?B?NTViZW1QdkZ5VUp5a3NxTmhPQ1VwVWJOUmJ5NTRsZm4vRVhWUW16dHFLWHV0?=
 =?utf-8?B?QWhvRzRIWGRzdlJCOTlxK3VQLzArVHJvTGYxZ1ZORE1yY3ZDZUV2M3UyYjBq?=
 =?utf-8?B?eUdNalVBT3hFTjBSR0lZbWFVYjM2SjhFM3NuVEVHc1JtS1krTVZzQW5NUzFZ?=
 =?utf-8?B?QkdxRURyT3RVSFhoWUtsM3hKQWkvc0ZvQ3JYbm5TczN6YmFFeFB0UmlPU2k1?=
 =?utf-8?B?NDk1R0JFclJDa3hGMlhNbU54SnlvTjlLMmx6RkpiVmN3aWZPNUhYcWVxOCtC?=
 =?utf-8?B?ZWo5aXc5QkxaOWVyUEtDenlUNHc3OVJyN2hQRmcyOHUraDRwZzkzWFczVzhn?=
 =?utf-8?B?M2hCTkNldHllRXlRWlJuTHdpNUZ3SXNyVzJ2cVFwWDJSeUEyWGE4TElTcnZJ?=
 =?utf-8?B?YkJCNC8vWUp0VThuYVFSYm5rWTNSN0wzdEpaU202K0RGMm5McWlOUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04816fab-1f4c-4bcd-528d-08df56e175cf
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:17:25.4834
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zYQlNeeUnoRUbyoqeSdzZXpgYDRl+Ti2qkr7vRBwJ8wAoYpPvSQhNYB9LPSBlGX4Ei7cRFbfDn3CWnZiJ0zUnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7092
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:17:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25344

On 26.11.26 11:30, Quirin Gylstorff wrote:
> Encrypting the rootfs with kas/opt/encrypt-all.yml takes longer than the
> default 600 seconds on the emulated arm64 CPU. Full disk encryption with
> fTPM and dracut boots with 1200 seconds. DRACUT_VERITY_DEVICE_TIMEOUT
> follows with its 60 s margin.

Hmm, why do we only notice this now? We is dracut slower as the current
setup where 600s where enough?

Jan

> 
> Use a weak default: local.conf is parsed before the machine
> configuration and must still be able to override it.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  conf/machine/qemu-arm64.conf | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/conf/machine/qemu-arm64.conf b/conf/machine/qemu-arm64.conf
> index 314d1430..008efb86 100644
> --- a/conf/machine/qemu-arm64.conf
> +++ b/conf/machine/qemu-arm64.conf
> @@ -16,3 +16,9 @@ USE_CIP_KERNEL_CONFIG = "1"
>  # watchdog is not yet supported in our QEMU executor for this platform, disable it
>  WDOG_TIMEOUT = "0"
>  INITRAMFS_WATCHDOG_DEVICE = ""
> +
> +# Encrypting the rootfs with encrypt-all is slow on the emulated arm64 CPU:
> +# double the default of 600 seconds. DRACUT_VERITY_DEVICE_TIMEOUT follows
> +# with its margin. Weak default: local.conf is parsed before the machine
> +# configuration and must be able to override it.
> +CRYPT_SETUP_TIMEOUT ?= "1200"


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
