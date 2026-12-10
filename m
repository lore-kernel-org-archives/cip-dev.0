Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25570.1796921715814744041
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=ctTZil+R;
 spf=pass (domain: siemens.com, ip: 52.101.70.53, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htBo4Ks12Cmf3xeb5jYDxO2WNksWyhIgMg+yhqXVhyWEdwyQurniD8QNdQC3nlwc7TmfefujzdN/1F6wpmGnp650YzOOQfM62Mh2GW5VfqzJfy2WI5iF8cbx8DfHhJMcgWpKPua7M3+2DkXIJDkMwAljMpWVBMcOkFIeQHIQmqvF/mb4MbDApFpZl0QlhZHrWlFHeF5/H9AXRWEjrO1NO4jIuaXYlGgJFTXoKvtaTw2NRPevCELpzHuV7UodQbNQHBpYHU8uftwugT2eRQqI4q9GDmh/4wFcAY5e6j6x9sZUO+2uaBrFOlUtrw0IT4kBQBpTeUW/oq7KQISITXgWBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBxJc6Pd77IykwK1PIRDmBNgZYlxVG4O2ZwerMNDRkg=;
 b=FdKzxqQgCL0c15jWsvxCNHMatyoH0eVFgdzwAKkvrYdmnLPBZ3+qV2Bp1Y/HJ9IHa5wiLTR86AK/audeLGK3o/aHGga5hz3UlArPt7UrUCni1xJhXI6JO7ccS2VzRWnLNusv4nadlPu9mFtSr+IX8W7wknSilHYprTw9yN3ceEGVAgHwsvrQt7/QMlcNFbg6LgHjeo9dAbIuBJn2cGnj3yCfDxkZDHnmd9+9UVWRQsC0kr5q406C2yfiN5qma7Iy99wtRUNYZqNFxsrP9b1CNIECN62wjLahmEvrV7YgxylxCsV2zMk6DQPQSS75JZ9j5yfrTI/k0kQq2em9jjtVcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBxJc6Pd77IykwK1PIRDmBNgZYlxVG4O2ZwerMNDRkg=;
 b=ctTZil+Rbapz9stgZL3W61BWzKjDmqzwqICTeh+620nLa8k25qKU7L8cnwbSw8tpOkMkyyHV5BAfPEW/utiJbj5G26ycZvVGlNcjtA4UfroRazsUgFqneWJhgBHGaxUbTAPZswKpRZQqwBTpD3eMgeQXC9p+bwISTUPSq8cjlSqiWon/ujP0mrQcKnYFbskZu0RbqvBEOmisLuYmoIcnJveQOrRJM6zfEOgHy8p/OPTL6U5emctzleKwAcHHZp9dGRFB2C7oH4r8F2DwsEtr2EuDqZN+ddO9C898TsDgRd5/oX9eevh0I6hOgduBegNcab6POSWYSw3Mw9CBABFkbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by VE1PR10MB866729.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Thu, 10 Dec 2026 16:55:11 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:55:11 +0000
Message-ID: <32d52ccb-9413-4af7-82c0-8ab771cd0373@siemens.com>
Date: Thu, 10 Dec 2026 17:55:08 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 13/21] efibootguard-boot: disable the
 dracut emergency shell
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-14-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-14-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0232.namprd03.prod.outlook.com
 (2603:10b6:408:f8::27) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|VE1PR10MB866729:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3112fd78-a2f0-400f-8957-3de745a6459d
request-id: bc556b6c-6f1c-466e-360c-08df56de5ab3
X-MS-Office365-Filtering-Correlation-Id: bc556b6c-6f1c-466e-360c-08df56de5ab3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|261022115727099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261028144727099003|261026140227099003|261026121527099003|261102130727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: d/3mS2sXU2XxIG2UZ6qrqUy4kECMsCcak0Qr9QwZ7VWn0HFeVkhnjPBQOL3fbKr68J0L+tLhnbTw/DJITAxkb9m41J6d0oVSxWUu3YVt+J42AX3jwaWccH2d0HiLJ0JzxjKMEQj8YYA2dfYWMnXSxdj6um3tvhFuzfxhEKvI1xoXS7TUSbJplgl3rQx7WNjVCn9a9/eB84z6l+uZhs9KZ7ymbCotKgGMF7mLNKD7xEeigZQBxtSQGX0JCs4yHdRua82U9yQ9G1yZqQgkVpjl5Z7kaF8udyRO/ox9+xuR6Iv1QiH6pBbYmslsbY1UR5UY3B2RjEg4sA7v45LDFP16DTuBGAYULcAwn0IBrFH3RSkto4csXT88paddlpvxiy1X1Upw05NHd5IVqBW7WcRRO5837mPgNEwiknHyIA2t0GyTEns+CdYBy3qHmVOQA4DykntcNpStolcDPhxX2sX5NCmtwypJzREo+fVu3yUxW27CGkazU4nlscmgl64rAvAKd0jS3RfUJeJ6kXJbh2UD174b5DzImsNV/meuN6J6I70awL5XKEhqHE6WqEtuq9GN4zHFXEsc4Q8B6kMfKLspQfXbd5vWZNB3FqUaLZGMlKfvuFUq1RaiTSjw+CM6GzqAAZO9jBGPRHCxJkBus2awT+j1k47HWHWHZf1uoz37ASA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261022115727099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGRXSGljZXlxeTZlZ28zY0JjY0tkeW9YbnRKQVRsSmJMTUNWdXUxZ0loZ0tr?=
 =?utf-8?B?VlZUOHhsWFpNenpRT1Fkb0hsc0U1VFRlRHJJTmhDVUJoMlRKZ084WE8rQkZ2?=
 =?utf-8?B?ZFNpd2M1TVQ4QnJ4S0Z1OFJWanlYaUZ6Rm1mVlkzL09iUGJRRU5NOUQ0YkZN?=
 =?utf-8?B?UmhWRTZjQWgxS2k5UmdKd29kekM5Zjlnb0lKRm51ZGVqK1BBMzJFQXFqdXpu?=
 =?utf-8?B?c0M3SG56LzcxSTRLUTNxblhaWVpLYVRnWUN6c0M0ZU9Zb0dhVHRMWmQ3c2c5?=
 =?utf-8?B?TzlHV3dIWTBDdUJLYWFVb0hQRlU3K1Z0WGt2ano0U0w2ZFh5cndyQ3FZbFNw?=
 =?utf-8?B?WWdxK3Z1K043dWxYMTIrY1YzQStRSllycVRCSGJOVUsvTTFtSlhnSGRQWks4?=
 =?utf-8?B?TzVMTVpaR2Q2UDN1WHlqVFZhbEdReFlzbW81U0VtUDZNMEViSTB6YklrVjJl?=
 =?utf-8?B?SVFVemlOcCs1S0djT0xReDlsNjdON1pYNW9oaWdkREVrU0poSkZraFBuMVJL?=
 =?utf-8?B?a2w1M2IwdnQ4YnJ6Y0xiajhaTWZ0WXpEcFQ3dGFIR1BPUjEySCtibWpXRXZz?=
 =?utf-8?B?VytSblpYdytLOVpvaWxObHpFN3lpeWgvWEY5bFBjSG5FRmpUb2x3dlZZUVRM?=
 =?utf-8?B?YVh6WGpVbmtCdDYwWGpsMnpGNWJDVnVvQUxiTHVremtxQ2Yva0cwWWp1bkZQ?=
 =?utf-8?B?Tzd5eWxObVlCOXN2N2pMVU1Wb3k4dHlzTWs3ODhKTkZ2WGk4cUkzSU1yMDJy?=
 =?utf-8?B?UE1YQnJXK3hvT2MzdzE3NHNFTTQydXVmVWR2VFNFMzF6WG9kd3hOcDhnbDlt?=
 =?utf-8?B?R29tdGM5emZhRG5naWpHWTBCV1hVWUI5VVZ4cjdxL1dWcGlYbXB1bWVhaTVU?=
 =?utf-8?B?RDBIK0QwcndZQk55M2t1QjB6K0Q4TzJQTHBnQUxLK0ZRQnpnSGhHRGs3QTRP?=
 =?utf-8?B?TVNPeGZmTTUzNmVEUHhWWjQvNGxTUWhLb2tGaFZGRTBBWjVMUCs0REdyckky?=
 =?utf-8?B?SkE3TFgrNDRGSkQ4ZFB1UVpwZXJuMGxCb2ZXaG1PKzlvTEFkdk4vS1NMVHlm?=
 =?utf-8?B?b0VvbTdkZTVMbXlKZkp0Q0M1WXlJVG1KZjdaZ1dPTDRxdk55b0s5eGt1U1hO?=
 =?utf-8?B?TkNlMElSbUxVMWkzNDk4VHRpRjBtcTZUVVBtRUFIZW1iRURLY3B2Q2FIaTF4?=
 =?utf-8?B?bmJyNm9iY2EwelJKK2dUaHVESEFZZi9sd05PVTA1RTE2aWF0anpQM0haSE9i?=
 =?utf-8?B?b2UvQUh5N29PNTYrYkFNWUtUWC9kVE5XQkYwTm9GZ2poN0tlR1J4dmJFbExQ?=
 =?utf-8?B?YVBuYXAyRmM1cXFtd2ZvZ2ViNTVvaTl6WTAzNFQ0WU9IYmpjODBJL2NUYUJN?=
 =?utf-8?B?OFNoejAvdG02QThvVXk2YjRrMWwzSHpGSmQ0SE85M1dJakVrRi90ckVucHBn?=
 =?utf-8?B?ZzdFQ1lKbjNNTmlnWGdQZElKMmE4RVJVaUVqQ3dNTXZxaFZEOXpVU3pUaXVB?=
 =?utf-8?B?aDR3ZjJDUzhJdEhYcmUzZVoxRjlxVEFId0hMTGg0Y3dYUEFTT2NoQktJS1Zx?=
 =?utf-8?B?RDV6YnIxWG9EZWhVYUJpNUZuc21SMUd5MUx5ZStaRWhoTmh5d1dNZjJwZVVh?=
 =?utf-8?B?azU4b3J5U1BDQmlCNDJPa09YWjhZYWJ3cTNSeXdQWElkYnBMZFBDWFFrNjR4?=
 =?utf-8?B?bGQrL3ZZODR1dHlqS1RZREg2cWpuSU1rdHlqMU8zREtxVXkzMkhYNG0raXBF?=
 =?utf-8?B?RVJCR09EUmM5N3VPRmRoVGZpS2luYXVIcnRtdWRIRlpnU2VTaENOZnRKRzJF?=
 =?utf-8?B?bnB3L0pTT1pmSU9wdVZRVCtyRmFDY29ZVG5sTEV3WWtXdm4xb1ZSZms3NmZU?=
 =?utf-8?B?K2VKNHpadHpVbkIwV3VZd2pscTRaeG9Uclh3SlFJOVgyaFp5V1VpNGxKMHhG?=
 =?utf-8?B?cUZSUDBjTWpGT0RGQ2Zmc3dWaHJKN1VkSUZRVm9aa0p1OHVhSisrTU1JK3Fw?=
 =?utf-8?B?ZTdhbnJ1Z1RKdjg5YWpLWnNIWjhSU05qNmY5ZjBnS2VGdkZONW1hbjVIVnkv?=
 =?utf-8?B?ZCs4TnUxeDZzWlZUUnRqMUxleFRoWTFhMHV0a0NmOTZRTGxGMVZNTDNrYzlZ?=
 =?utf-8?B?d3N5b1ppa3lFQy9WaGwrYnFrbEw3SU1VenZYWkhmcUVHN1BCRXdjVnlKRnFt?=
 =?utf-8?B?NHJkU3JCK2VlVnU1ODE3VGRzdFZFWG51NjZiYWt0d21rNWQyRUo1T2NPdzFJ?=
 =?utf-8?B?M1dVV09LTXlhVExEc0xQYUJtVkZFZ3ZqK29RZUVrN0RCWmxpWkNTODYxa3RB?=
 =?utf-8?B?M0pCNGR3MTF4Uk9KdVRDbGpPWUZsYjdNZGYyRWZXdWJQRkJHeUR1QT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc556b6c-6f1c-466e-360c-08df56de5ab3
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:55:11.4954
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KqdSOG7OS+pMKrMryIz668rO6A7kyjoDtUbj8rJqeI6WRB3jePrcho+YWQDTi3J/M/2FBNRfqrw0qADdRSoGuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB866729
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:55:26 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25340

On 26.11.26 11:29, Quirin Gylstorff wrote:
> When the dracut initramfs fails, for example because the verity root
> cannot be found or fails verification, it drops into an emergency
> shell by default. On a field device this gives an unauthenticated root
> shell before the verified rootfs is mounted, which circumvents secure
> boot and dm-verity.
> 
> Add rd.shell=0 rd.emergency=reboot to the dracut kernel command line
> so that a failing initramfs reboots instead. With efibootguard, the
> reboot lets the boot counter expire so that the other partition set is
> tried.
> 
> The options are taken from INITRD_EMERGENCY_CMDLINE, so a development
> image can override them, for example with rd.shell=1. The default is
> defined once, in read-only-rootfs.bbclass. An empty
> INITRD_EMERGENCY_CMDLINE emits no arguments: wic does not receive empty
> variables, so the plugin takes an unset variable as empty and has no
> default of its own.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  classes-recipe/read-only-rootfs.bbclass             | 5 ++++-
>  scripts/lib/wic/plugins/source/efibootguard-boot.py | 6 ++++--
>  2 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/classes-recipe/read-only-rootfs.bbclass b/classes-recipe/read-only-rootfs.bbclass
> index bea339b5..0c30f131 100644
> --- a/classes-recipe/read-only-rootfs.bbclass
> +++ b/classes-recipe/read-only-rootfs.bbclass
> @@ -14,7 +14,10 @@ IMAGE_INITRD = "${INITRAMFS_RECIPE}"
>  
>  do_image_wic[depends] += "${INITRAMFS_RECIPE}:do_build"
>  
> -WICVARS += "RO_ROOTFS_TYPE ROOTFS_CONTAINER_TYPE IMAGE_FULLNAME INITRD_CMDLINE_STYLE DRACUT_VERITY_DEVICE_LINK"
> +# Kernel command line arguments that keep the dracut initrd from stopping in an
> +# emergency shell. Set it to an empty string to emit none of them.
> +INITRD_EMERGENCY_CMDLINE ?= "rd.shell=0 rd.emergency=reboot"

This depends on :secureboot. We very likely want to keep the debuggable
default for other configs.

Jan

> +WICVARS += "RO_ROOTFS_TYPE ROOTFS_CONTAINER_TYPE IMAGE_FULLNAME INITRD_CMDLINE_STYLE INITRD_EMERGENCY_CMDLINE DRACUT_VERITY_DEVICE_LINK"
>  
>  python () {
>      if d.getVar('RO_ROOTFS_TYPE') == 'verity':
> diff --git a/scripts/lib/wic/plugins/source/efibootguard-boot.py b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> index 1259c89d..e87b8610 100644
> --- a/scripts/lib/wic/plugins/source/efibootguard-boot.py
> +++ b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> @@ -259,14 +259,16 @@ class EfibootguardBootPlugin(SourcePlugin):
>              raise WicError("efibootguard-boot: no root-hash in %s.verity.env"
>                             % cls._required_var("IMAGE_FULLNAME"))
>          rootfstype = cls._required_var("RO_ROOTFS_TYPE")
> +        # An empty variable is not exported to wic, it is unset here: no arguments
> +        emergency = get_bitbake_var("INITRD_EMERGENCY_CMDLINE") or ""
>          verity_link = cls._required_var("DRACUT_VERITY_DEVICE_LINK")
>          return (" roothash=%s"
>                  " systemd.verity_root_options=panic-on-corruption,%s"
>                  " systemd.verity_root_data=/dev/%s"
>                  " systemd.verity_root_hash=/dev/%s"
> -                " root=/dev/mapper/root rootfstype=%s ro"
> +                " root=/dev/mapper/root rootfstype=%s ro%s"
>                  % (root_hash, ",".join(rest), verity_link, verity_link,
> -                   rootfstype))
> +                   rootfstype, " " + emergency if emergency else ""))
>  
>      @classmethod
>      def _get_abrootfs_opts(cls):

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
