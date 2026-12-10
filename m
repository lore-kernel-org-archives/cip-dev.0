Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.38])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26028.1796922847219321560
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 09:14:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=xmVrEAgc;
 spf=pass (domain: siemens.com, ip: 52.101.83.38, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fpVKuf6YwiScBpTm0HqAu3Rcddh7ZpZawmtbnryHxdrjz+DUHDzKAZPv+t65ed4ZKheNCgodUQqi7Q95qlXJouXOZDv0yL91A7kpaEJL4RULN4gDkXY+JkcnEyl61m4lLuxJIDskgbKjQo6mDmdsPB8GLinoSuNLpZ3C8XzLQh+5waBJjgvssUMd0ouxrvl7L+PyWbRH15x6VuqJHCl7syxDM/56nazANosnUtDRc8YT+e9xRFQDmomvoSdZ9HDF9iqf+SKjVgsk41zIqwRQnRZ8dMf8Rvwea+NkkTrbv570M5/EkWlRmVOK3TzRPqlC9BE7Brwa1ZVLezEREgHPdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QpIHvXupgG3wVohqrOTlMwG+VDuZVXf0aPaTc8BmSDg=;
 b=Q9iKJtL35zCyRMBOfnXYuBmq7IozMWggeXq+eTcWoKp5JBSRDJ+Ww6nN1+QNPP2PJx8aDKKAtepAsE5YBqbhrhNtLvN8/1eUS9glGtL3bJC0KjzMu9cyajOy+aw4Nn3beQyYPty3ePlWEaUz0TCuuf9b22edKGfq69vF90q61yg5cXZNp7mMx2JyFNuZxH1nHM1yDtU0xtn1v/zo7AUjf32fOEMqmhHJ1GtVwpnjnjPwIDdClTr0kbMvgECCjrEU3vsbpEH+tpAx70hkOFpWfTqf3IR0r/5l65NJHh+KZ9X1YKdstjyjsFky3IRpoREhkPYAFzGZrnCA4RwnQCu6jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QpIHvXupgG3wVohqrOTlMwG+VDuZVXf0aPaTc8BmSDg=;
 b=xmVrEAgcGaPQOIKkSKYndjvmi21d9G2Ta7yp9kWAg+R3UHz47iIYp4DryW9pZRiwY7L+z7Z5JrmVcEdzYp44g4svQbuFFYSr1cc4QPTb0D8sX0L7zFwW4St9D3mB0EMWGA/SLEO7XA45HYBFsEENeZR+NMnFkuG6j6tTMHibh6xfheKL+7+5KU0D120JokTShi6PfcGvC0Ub3gj5/cLXTyaBpYCnqoQD9q1wuUAWj51eGixZJvkcnf567gNCjZdAOM5RGBiV50M1hg6CK/mTz2iJPnoLyLlt7ParqQNZzTKWb7Cz+yRM5l/9FqoPT6MGGPgEE4Stnbo62fI27CyvXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DB8PR10MB3861.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 17:14:03 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:14:03 +0000
Message-ID: <6c7a1d35-4c9f-44fe-b858-cfedc0d14c03@siemens.com>
Date: Thu, 10 Dec 2026 18:14:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 17/21] Kconfig: add option to generate
 initramfs with dracut
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-18-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-18-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0281.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DB8PR10MB3861:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b94610b-4b85-4527-9fcc-eff700c18e06
request-id: 43167548-6b14-4db7-e3b0-08df56e0fd20
X-MS-Office365-Filtering-Correlation-Id: 43167548-6b14-4db7-e3b0-08df56e0fd20
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4143699003|56012099006|11063799006|6133799003|18002099003|22082099003|55112099003|10067099003|261022105027099003|261026140227099003|261022075727099003|261022115727099003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: DXqc3fjmgEQ4sfQo8KnFCKpsDBFEjrmdlDuL/GsxflsN8sgcOSJm6OeaSgfhBGGkAtYD2Jtkdrbg1eqPNUpHB+RrSCm4CQINbAPRIjo42K5P+PcQUAVt1iD7zva1lLQIbIdzeW8n+EH1lEeZoEDlsz95UNEWIqdnQSThu5478HNXjMDoPMEPUyxS2uOBZXo62gRvDa9lvXKxX5z6gzJA4saO3cx0e3YXx03CUtT53K11TfVL2MkaAe7NHELfM9PqwPO+HMfXUi1zcQjdHMPPHRPMw/Luk6rFgZ/yvsq1h/xRFjYSWm4CyI9H+sguQ8LZ3f8+Pkwi2oxmeiPgxkFzjlW5GwGkQTRu16SYirDvwaq9vXPx4iVuWSn5vnVcCj4pN+dUlzYMLSJqORd7kKxBb+L5SCUBhf2N29uxViCeL6erDnJKQmdkoQg+z0bth3Ua2ovb/ncgKJ3RRVSUEgeRTgSq+0T+iH2gPm1HI6JWZnzoKZUtdmNJxwGK5QS1hlNN+griK7TpFOvX5k+mhWAa7IDWcbpeZ3QkjM3K1J1B8+VtumZaB1KGND7fhcDoRurmDFVJaH3cigv4ePHEKPPqCawCLjx6K4ymIySUagGsN9EawS+TKq1SuK1R2xhbzFfzSkZ367QBgjmpQ8ty2l6vfW6wEr6EEzO6zTX/oRCfssE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(55112099003)(10067099003)(261022105027099003)(261026140227099003)(261022075727099003)(261022115727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnhSNFdKR2RPQkdCNldWSkpKWTZsQ0ZOS0NWMytmQ3ltc0oyL0ZnNHAyd1hU?=
 =?utf-8?B?NmZkd0dZMXJjK0g5Wm5Rei9ySWpMeitRNThpMERBay9NMmo0R05NNG9iR3FX?=
 =?utf-8?B?UUZaNDdTZU02dk1RQW9HRmlhYk5MekNMSnUzcjcvUDlpa1NkMEJ3YTBORnRn?=
 =?utf-8?B?Mkw1cDFlaWpxcGtrTlBjdk1lZnd0ejNodkFsc0NiWEdRNEpicW5yTDZJZjJI?=
 =?utf-8?B?aGpLNVlwNTQrOWh2aUkwYlVIQVpMRGM5eFZyU0IvT2Z3TFduUEpoVE5PeTY2?=
 =?utf-8?B?WUxoMGR1R2E2b3NNcDZpcDNHeG5oaUpCUjF4VDJyQU5JOGpuN3pXVHd1T0VQ?=
 =?utf-8?B?aEptMWdWWnJLb0h0QmE2aFBEV25JT1hhK1NNWEhkMmtDaVdKbjlGWEcrQW9v?=
 =?utf-8?B?V3VjMnZsU0lWQjFLWVo5VC9MTzl5VGFnZEN3SU1hM29NUW1yQVc2SnB5L1ZZ?=
 =?utf-8?B?STUzMlQyaVVBU04yOFU2U2g3MFlDcjFwaGZNK1R5bllDR0dKNGhaREFGWkNZ?=
 =?utf-8?B?WGN2U1dYSDlLOENVWjlZYWR0ckh2Vml1NFNaZ2RwRnphRTlKSzVCRkw2bTZi?=
 =?utf-8?B?SXY4RlYwY25iVFpSS1FoVTk2NHU3aGhnWXVUYnlGUU1KbEJvSzhZVzcwQStK?=
 =?utf-8?B?Z0NZNDl0ZGlqdjBJOG44ZUwvb0d3RGEzS1hxQ0sxc05PYVJLYks4aGVZS0Ft?=
 =?utf-8?B?U2h4cmIwR3phaWFBOCtRYXhSMFFscm9FQjNiWTZJSys3V3lXUXZGWlBtRytp?=
 =?utf-8?B?RlFCaHh2d1hvL1o0ajFoeVZkR28vcEpxbkRMVDgwb29YbUdsd3F1OVVNamp6?=
 =?utf-8?B?VW1mUVBxYnRnbW1vSlQ2ZURqYW9MQWJQVnFOdVFwRjBTS285QkRvVGJVcEYv?=
 =?utf-8?B?V29YL1FMTE92MTMzY3AxVXlEbHMvTDdqY0hWSG5CbU52UWxOdERJNEV4WHA4?=
 =?utf-8?B?NGExU2VWZzlPK29UVXcySGhxSzArc1ZJWFdMRStWSU01STBZZlhDeDdxUUZh?=
 =?utf-8?B?bm9ncEtTekJ4U2E5MlZCRW1NM2FNMElRVU4yWXQrNEtLcXNUakp2dWRyV2RT?=
 =?utf-8?B?bHFRWE4yY0dPSEtwL1YrRFo1a2QwQWkwaldaaVB0Z3RXSUNITFdJMWNOaWJw?=
 =?utf-8?B?NGoxV0JneTA3Umg2REYyRU1uWEhud2FCMGxIY3pkUWlUVlRxS21lSkk4cTFM?=
 =?utf-8?B?bmJRVDFKcmlRb0c1RThhL25JeVRmbEtSZTZqK1BscmhZenREcWpZb2VhUjlN?=
 =?utf-8?B?eWdNN0FzTjBHbkJzcnpuL01YdnNWUmhZZGhFWmhWcG1zLzRZU3c5a2dEdWdZ?=
 =?utf-8?B?eFZwRiszaHRPbHdaenJoS1YrQlZUc2ZIK2ozbzQ3VStaczJ3d3hEOGtlVURj?=
 =?utf-8?B?dVhZSytlVmpCU2ljNWJ4MmQvUXBCOWh2MWIvMUtsQUFDT05FUVpVSUZ5QnZR?=
 =?utf-8?B?bytidWZlRm5TRjhscE5XODlkeG1PYlVialNhNStjNjh6TmJxejdxdUdxMWdG?=
 =?utf-8?B?cVhxUkY0TTlSV0lJRG9KTDJvVTRRTVVDbWZsWHJKNFZEY2tuaFdVOWhEVG5s?=
 =?utf-8?B?bDZSWmFlMFduQ05ZQWRqRm1GS0RWeW5tUTVEcmJUV3hybnRxQnFPLzgxemdW?=
 =?utf-8?B?K1dwZXV2S3FXYkJ5S1FtSDlrYzZHL0swOVJiQWJmTVBSbDNTUlk2OTQzSGxU?=
 =?utf-8?B?ampNa0hXSFhwanJLWXM2NFRxR1luWHZucVNOL2ZUSnFQWGtTR25rZkJYdXIv?=
 =?utf-8?B?R1kvTjA3OHlINDBtMGt0VlNJR3JKNksxVWtpMkNlL0N2STFVc2w5UFArMzEx?=
 =?utf-8?B?b0RHSW9ZUmNaaWF5UFhHb1RrcHhnRjZuclFlVFphbDJWVU5UNTg5SnZJWUxC?=
 =?utf-8?B?TkNvSXI0T2FBbk55bWdSbmFLeE45UjNOVmJhbDJZc3pDdzNiUTM3QmRlNDNo?=
 =?utf-8?B?U1FoQkYyWENwTS9uQ09VVjhGQURWY29KelpabjNnV245ejBBQnZseE9kUUZV?=
 =?utf-8?B?M0Yya3FrQ052QitpM3VxeHh3ZmFxK1NIUGRFMFo2WXI5dXJMSFZ5K2hxZUNU?=
 =?utf-8?B?RXVFdjVZc1E2b0x4RVdJWFgxYnNwTXAyUzBTNncvZ0J3WlZiWnE5TVpzZGZz?=
 =?utf-8?B?NTBJMUlvbEw3SS9LRVdmVGFhcUg4R3loQ28weERpRE9YR0lEcENaZi9Jb05D?=
 =?utf-8?B?RkZnTnNnTzV1WndOcG5PL3VMWU5FKzZrZ254elZ3UktsTnpBZWN5eDczbzZ4?=
 =?utf-8?B?WjFMdnhFSWZtTTNKOEh5eGVnMlhuWmdXY1pJZjAwMHNCcDdRTHFhcHR5VEFa?=
 =?utf-8?B?eW5ZREVVZmt0ektKTUNyZlNXYlFBMGtVY0diZkdROEpwZ0NkOG5zUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43167548-6b14-4db7-e3b0-08df56e0fd20
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:14:03.0189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zO1jrPd7+Elp7MthHTzhEXImpMHqjJi5wvUye4u0EVf9cZPWfEb9u+/8Qa0ODs+dC5ZzUKbBG7Cps0boR6CsYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3861
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 17:14:16 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25342

On 26.11.26 11:30, Quirin Gylstorff wrote:
> Let the kas menu select kas/opt/dracut.yml. The dracut initramfs is only
> used with the efibootguard-boot wic plugin and a verity root, which come
> with SWUpdate, so the option depends on it. As dracut always uses a
> verity root, the separate verity option is not offered with it.
> 
> Factory reset requires EFI variables with dracut, so it is not offered
> without them. fTPM/StMM is supported: the initrd gets the TEE and fTPM
> drivers, and tee-supplicant if it runs in userland. Encrypted data
> partitions and, with kas/opt/encrypt-all.yml, an encrypted rootfs are
> supported.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  Kconfig | 25 ++++++++++++++++++++++++-
>  1 file changed, 24 insertions(+), 1 deletion(-)
> 
> diff --git a/Kconfig b/Kconfig
> index df71aa36..a3b89e60 100644
> --- a/Kconfig
> +++ b/Kconfig
> @@ -279,6 +279,25 @@ config KAS_INCLUDE_TESTING
>  	string
>  	default "kas/opt/test.yml" if IMAGE_TESTING
>  
> +config IMAGE_DRACUT
> +	bool "Use dracut to generate the initramfs"
> +	depends on !DEBIAN_BUSTER && !DEBIAN_BULLSEYE && !DEBIAN_BOOKWORM
> +	# IMAGE_SWUPDATE is only available with a kernel (not 4.4, 4.19 or
> +	# NO_KERNEL), so these are excluded as well.

This AI comment is not consistent. Better drop it.

> +	depends on IMAGE_SWUPDATE

Why that? Why can't we allow generating dracut initramfs for
non-swupdate images, even if does not pull anything interesting from
isar-cip-core?

> +	help
> +	  Generate the initramfs with dracut instead of initramfs-tools.
> +	  The rootfs is always protected with dm-verity. Without secure
> +	  boot the unified kernel image and its root hash are unsigned:
> +	  verity then only selects the A/B rootfs and detects accidental
> +	  corruption; it does not protect against tampering.
> +	  Encrypted data partitions and, with kas/opt/encrypt-all.yml, an
> +	  encrypted rootfs are supported.

AI slob. Please explain the thing that are of real interest to users. If
secure boot is off, you don't get secure boot, no matter which initramfs
generator is used and what limitations it has. Also kas options are
irrelevant in the Kconfig menu. And more.

Comments, many documentation, and such help texts are still not well
generated *unsupervised* by AI. It babbles way too much.

> +
> +config KAS_INCLUDE_DRACUT
> +	string
> +	default "kas/opt/dracut.yml" if IMAGE_DRACUT
> +
>  if !KERNEL_4_4 && !KERNEL_4_19 && !NO_KERNEL
>  
>  config IMAGE_SECURITY
> @@ -341,10 +360,12 @@ config IMAGE_SECURE_BOOT
>  config IMAGE_ROOTFS_CONTAINER_VERITY
>  	bool "Protect the read-only rootfs with dm-verity"
>  	depends on !IMAGE_SECURE_BOOT
> +	depends on !IMAGE_DRACUT

...which is logically wrong.

>  	help
>  	  Wrap the read-only rootfs in a dm-verity container. Without secure
>  	  boot, dm-verity detects corruption of the rootfs, but the root hash is
> -	  not authenticated. Secure boot always enables dm-verity.
> +	  not authenticated. Secure boot and the dracut initramfs always
> +	  enable dm-verity.

As explained here. We must avoid that by designing the option files
properly.

>  
>  config KAS_INCLUDE_ROOTFS_CONTAINER_VERITY
>  	string
> @@ -383,9 +404,11 @@ config SEPARATE_HOME_PARTITION
>  config FACTORY_RESET
>  	bool "Enable factory reset"
>  	depends on IMAGE_SWUPDATE && (HAS_EFIVARS || !(IMAGE_FULL_ENCRYPTION || IMAGE_DATA_ENCRYPTION))
> +	depends on HAS_EFIVARS || !IMAGE_DRACUT
>  	help
>  	  This adds the necessary packages to request and execute a factory
>  	  reset of the persistent partition. See also ./doc/README.factory-reset.md.
> +	  With the dracut initramfs, factory reset requires EFI variables.

And this is what the logic above already states. And if that dependency
kicks in, the help is useless because its invisible in the menu.

// add 1 to i
i += 1;

Even latest models must have been trained on such nonsense...

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
