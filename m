Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.16])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25473.1796921486634454985
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:51:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Wp2LKlPH;
 spf=pass (domain: siemens.com, ip: 52.101.70.16, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzDPea+r9g6A3UMQp4tsPla+KDSPX/aIeIUt/umTI/GMNG8aMbs4+R5sf06pWyd83fIzQ9mmYIFNVEzPXm7pYtseEGWsgnhaTO4DtqzDAb+Idoc8KdsgnjvgFQXOf9Vsw2ILDTxe4Eq0lbdpsVhnU52ZejuuVPYjq4ljiEof/GRcVOF5fNmGt7JAKGnD2iUXnkA0kcATViZrzGdCqiTXFfIrbaLg3puQGtma5GA8DR+IAed54W3uQtMEGUMNGaRlxM5M7Zr7BRfx29cDc5ZVw+fSFVPHOUDE0V+KxUw3RhERKr7vqSEj8/xwLKMR+NIGlNpgTlXVvoqBccdKBFcafw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vgg+5X8L3NHwZOU18IKnAkvUkM+f8KvyBfqGD3XtBS4=;
 b=sGI8l+GXKStw5GM6dhOFekSU9nxmJ6wr2Mg6dcFDUSzcihZI+ihdoKxMoNdExL98huCQiSNUTYZwTvTthllE3iQGihIgJgBdKc/3z11Ls1dERbgU5tOCKJnE3ltLEHjEanuNBHSOV5kYJvl8M8z9mcRdBlttfJsH2MN3KBHSKIY3FXUtJoEj57QDiUh5lPzi2j4tpYcEiR3bbwUhlp+i0/J/ELAW80qj3YP/7DT0PTn5d6u6RoL7HASq4JVSM6/OBe/AVM/xiQi93AtcEx1vAgD0XEidVQo2gfHT19ND3imQ5MyxyA58JBrc8XecOANdRv4G88UIFaINxQYsfOv0SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vgg+5X8L3NHwZOU18IKnAkvUkM+f8KvyBfqGD3XtBS4=;
 b=Wp2LKlPHFlMmhYoiD5MoJTO9uFNXQlaysb6iKfUvm9B0P98lzoSx3V/JtT7LAeOr0FbGm8GC7rlZ70DixzWZNpwxuE0lWvoxza6ywbHH/kxJqAS2A0drLNNStE6vmAeu16h4oLC4i3+wAePdCRULIPKuaL4sZlx5kZNkjL40Wlq3kdVgQHmnMYL/DK218E+sK16bVeLCVOquCxPWZYYc/Hp3i737T9pYYnOJLwGhXlQpKznnA9Kj6vKxK51YDKL7fOGx6d1/1uiCs//E3oEqMp+pgi/jfPljmn3OSZ3jEEpAXvamIw/x3ek31wnkTmfqh/I8mdIDobbfCo8ArJoRwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by CPHPR10MB389054.EURPRD10.PROD.OUTLOOK.COM with
 HTTP via P2P; Thu, 10 Dec 2026 16:51:23 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:51:23 +0000
Message-ID: <fb167ed4-4da6-4028-93ae-77a681475d40@siemens.com>
Date: Thu, 10 Dec 2026 17:51:22 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 08/21] customizations: make systemd
 watchdog timeout configurable
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org,
 Alexander Heinisch <alexander.heinisch@siemens.com>
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <20261126103007.2922985-9-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-9-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0206.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ad::15) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|CPHPR10MB389054:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5f82a970-6021-4381-8ba0-67263ca42352
request-id: 3780342f-e3e0-42da-6e22-08df56ddd292
X-MS-Office365-Filtering-Correlation-Id: 3780342f-e3e0-42da-6e22-08df56ddd292
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|55112099003|261022115727099003|261022075727099003|261022105027099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|18002099003|11063799006|4143699003|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 0GF5B8AXRiuzm4oDykVciB2g4pBdEVfAsv7gKZIj+UrO9qsc+G1Q+B1/o1fTk9sbnpubPzIJ+Fc/rEhwoA4g4krLb9aHtAefJR+ZrFBSfMbyPQlfaCY2I0qW2m/h7FJqK3cL3LJuNjtzEnfatQzc660Mjy+jW6hNjDJ+R2eV8TSncPpwDHxfwv+cdlNvxQdpy7OtyMc6ycOSKV/FQsprWAEVbZM80kziKWVH52zXJjCsBKceSHEqbPUv02sURNRF3eLi++z2E3beKYwf0VnViEN9kBb6nfRQyOsdZEpurge3IUxZyzq+iC69CGxc8o0XwwFHYpGwWBbzSWi9ZHEle0U8ypEzQVT1NFMjnV0goCM16R3pqmusx4RDctZML2dlLvfUUqrBD5pz1joQQRj26S6X/QebB4Teckf5WGvFvHcJ7RYLqImFmcyannbgjMOWTQRQ4Nm3jM7mNqzCbD39myqGgVH8Q0BjZ7a/HZKDQOzNBANzjO37XOF57wM7KLXU+rHsXwyBFtztqh8axjjBk+6F324E/fA9BBA867noKycjyL+eAkyp56UOoQ90LnNVeYJMQXI9JMc97uABXU35+jb6u2YenuAaeACVuDX/qzhswHmTOSJpfxTf7Jci7U7IhMODx/TmVTXdddMqnwaFWgk2bUJ6sGHXYpzHNV/Zpss=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(55112099003)(261022115727099003)(261022075727099003)(261022105027099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(18002099003)(11063799006)(4143699003)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmtIbzJyWTBLZG1PK0VQOUZsMFFnTHA1cFhuVTRoUHM0dllQemVNcm1UazVD?=
 =?utf-8?B?dFJiemxVRXFCc2lmdDJQeXNxd1BlQ2tlaU41WjBMN2k5M2FaYlg5dlQ5Qllk?=
 =?utf-8?B?N2NZTUlnM2tEbm1VMjl1S2x4ZHkraGVvRGt5UmErL0F0UDZUN3JoWnkwTkIr?=
 =?utf-8?B?MHRxTkk0TlNpZmQzL1NXQmQ4b2hjdE94OTV3SXc5SjVVQTlzQnRTRENCR0Mz?=
 =?utf-8?B?MDNjRkF2ZXV6THFTeERONkxETkhVYjgyclZlYkwyTnNxSW5WdzNtcExBeGZ3?=
 =?utf-8?B?eTRBNDB6S1FjVmVUV3NaODdoMkNEbFpUcy9MMVRjNkNyUXJSOExhcFZ2QkFy?=
 =?utf-8?B?MVhiNmZnZytFQU50NEJhTnAzODhFU1VHYlp4WkZ0Z1cxVmVxbXpYWlVWazVG?=
 =?utf-8?B?SkVVUmlYRUl3V2c4RXM0VDlFSGhpbUUxTHVlclVNekZvSUJwOVlkTGg4eXBX?=
 =?utf-8?B?NmFFb2VtV2s4azY1cXhyR1Aya25NeExtMGJ0N3JJQ2dDS0lDdUxMUm1OSXJD?=
 =?utf-8?B?QWIyL2pqdmg3V05DdGtQeEtycC9IZlhScnNyZkZXRG45STJDOHBlaE5KWXpx?=
 =?utf-8?B?aHZuYXhVU3VHdkhuMXFTODZIQlc5dmxaM0Rra0VXUDJnbXQwS3J2dXNIaG1H?=
 =?utf-8?B?TjhLMnZvMlJFTXBpS3Bzb3RnTExOZ1pya2xRQnA3NFZXVUtuNTdqV3A4YzJQ?=
 =?utf-8?B?UEdhZHVFNUwwQzdTREJHQWNvRkx1NFYwOEhLMDBNSDljRHJTSjc2a2xBVFBw?=
 =?utf-8?B?ckZ0WFFtNjJ6Tm0rR2ZGTkllcjZsenFMVE83L25PaVpPQ3Vsb01iV2Fna2Yz?=
 =?utf-8?B?cFR2clNxZkZwdkZKc21Hd083Vit2aDJFeW9sRGg5WWtIc3V0R3NlcmZVb0Mz?=
 =?utf-8?B?WWc5K0FsRWxaT2pFbUROREt2aEZaSVNwN1VhSDNGc0kycG1NZkRHSUF3WmFS?=
 =?utf-8?B?UmNuVmZKZC9XQXY0ZUlRRVdTc05CcTB3WkFMaEo4KzRCWEpCcXI4LzM1ZFhP?=
 =?utf-8?B?b2FNN1c0endCbExVRVhZaUFHVmFrRVlGNk8zcjZOVWl6MEJZMlpnc01TaW0x?=
 =?utf-8?B?UjBRVlk4N3RYbXR3ZUhNWlQ2aGRlSHdxN3hnWFdhc1NOSlBMQ1RWQnNiUEI5?=
 =?utf-8?B?MlZqSkVuNi92NDJPQWJYakJZL3hac0ZqRGZSYUU5RnhhS2xrSUVvRUxKTWFL?=
 =?utf-8?B?TFhCM2Y2dXVSYmFxMEc2eWNaY1ZkNlZERUlHQitiUDBKYS9nTGVQcFJTSFlT?=
 =?utf-8?B?K21xS1FpZGt6dTlOYVd1dm9YSmRvZ2VsVWZZWjgvYUZHSDhGaXg5eUloNFNh?=
 =?utf-8?B?MmJOZkI3YXAyVlNzZG8rTnllelBmN3YzVGxlK1pOWlNibWFRdmhhdEZ4amJo?=
 =?utf-8?B?QWw5TDZlQ2ZkUi9SUDdHRjhZVHVJZVNEWENlZm9KL2I2cUtCaUtMRmwzeUVv?=
 =?utf-8?B?NVlrY1NiQllpTk5Eb2hqZmZOb01NbXM0aWRuSjdpNk1TVHhDQXJsczNNamFh?=
 =?utf-8?B?UStubUo2VXo2MDZaNTJlYUhPUVpYNFo3SXpVTkx3Y1lwR2xoUHAyd3VieG1n?=
 =?utf-8?B?MXFWa0FWRlNLT2ltOHZsSFUvc3JXcHpqTHQxTlNDL01OVWg2RURmU0t5ajEx?=
 =?utf-8?B?bFRNZ3c5eHZ5am9memJNUEVuNytJV1liTk93Nm45MHluUS9Na3BvUDNDdjEw?=
 =?utf-8?B?SHAxK0NmQmNncHJhMnowM09RSDVOdVp2TG1VMWFOZHNleTBRaDY0L3ZscUt2?=
 =?utf-8?B?OVBuMTQwNEFyaGFnNXVMbVllS3NuZXZPL1ZVMGFjYUpUOUtielBGTXVnWGpz?=
 =?utf-8?B?WmNyOStJdWsrQ0ZSQW8yKzFxQVR3ZGl4ME54Q2V4UlVPdVRRZE0rWHBkdnU0?=
 =?utf-8?B?Y1FzN0Y2YlRtWjZVUXRqVVh5NGZWT3AwMUJrNVdRcGVxMGN6NjlRUVUva1RG?=
 =?utf-8?B?VWdiZ2xQKzRxbE1kOTh2N1ZhaWZ4emw0UEdwZ1lVQVpkYlRQZDBBUXExblVV?=
 =?utf-8?B?QTQyUk9QV3ZvSzRrY3liMURSSDZLR05LL0x2SlJsT0UvUGxBZnJkM21sd1J4?=
 =?utf-8?B?TURBNDl6RGJ0anVjSWVQYmxma1Y3b0d0K1Q3ek04LytpelAyaE5WREFlWld6?=
 =?utf-8?B?ajY1RmFmVmVHMHZMN011MzJEaVhScjlKelZQbW9Jbm5aZGVUbjRtQkkvU2xH?=
 =?utf-8?B?ZERwZkg3eTJXUHdQTmZMK2EyakhoSFhKZG9XOStHNFRJQnloa1hPb1NrRnB1?=
 =?utf-8?B?SzRQeXBpU1hXQ3JFcE96U1pPTFd2UjAxYmdhQnRwQXo5VWtVbnRFbWovNTg0?=
 =?utf-8?B?aVRwcDZYZjN0U2txcWdiWm1YbTVQNTRBTmxuWUV4M2daVEk4MXU4Zz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3780342f-e3e0-42da-6e22-08df56ddd292
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:51:23.1462
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ioqtFNNspXVBR2HQm+sRNS7/TVvpv3UilUTCdE9ZigRGOMA/mK4s3deFlPpbev1klnUqocn2yFNq7kEV5cx7JA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR10MB389054
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:51:36 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25339

On 26.11.26 11:29, Quirin Gylstorff wrote:
> The runtime watchdog timeout of systemd in the rootfs was fixed in
> 99-watchdog.conf. SYSTEMD_WATCHDOG_TIMEOUT sets it now. It follows
> WDOG_TIMEOUT, the timeout of the bootloader, but falls back to 60 seconds
> when WDOG_TIMEOUT is 0: that value means that EFI Boot Guard does not
> enable the watchdog, as U-Boot or the kernel already started it, and
> systemd still has to service it. Set SYSTEMD_WATCHDOG_TIMEOUT to 0 to
> disable the runtime watchdog, as kas/opt/disable-watchdog.yml does.
> 
> WDOG_TIMEOUT now has a default in the distro configuration. As
> INITRAMFS_WATCHDOG_DEVICE depends on it, machines that did not set it
> before (for example hihope-rzg2m or x86-uefi built without the kas menu)
> now also get /dev/watchdog serviced by the initramfs-tools crypt and
> factory-reset hooks.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
>  Kconfig                                             |  5 ++++-
>  conf/distro/cip-core-common.inc                     | 13 ++++++++++++-
>  conf/machine/qemu-amd64.conf                        |  3 ++-
>  kas/opt/disable-watchdog.yml                        |  1 +
>  recipes-core/customizations/common.inc              |  6 +++---
>  recipes-core/customizations/files/99-watchdog.conf  |  6 ------
>  .../customizations/files/99-watchdog.conf.tmpl      |  8 ++++++++
>  recipes-core/images/swupdate-efibootguard.inc       |  1 -
>  8 files changed, 30 insertions(+), 13 deletions(-)
>  delete mode 100644 recipes-core/customizations/files/99-watchdog.conf
>  create mode 100644 recipes-core/customizations/files/99-watchdog.conf.tmpl
> 
> diff --git a/Kconfig b/Kconfig
> index 929373d9..df71aa36 100644
> --- a/Kconfig
> +++ b/Kconfig
> @@ -413,7 +413,10 @@ config WDOG_TIMEOUT
>  	  needs to be large enough so that systemd can take over the watchdog,
>  	  continuing to drive it via Linux.
>  
> -	  Set to 0 for disabling the watchdog in case hardware lacks support.
> +	  Set to 0 if EFI Boot Guard should not enable the watchdog, for
> +	  example because the hardware lacks support or firmware or the kernel
> +	  already drive it. The systemd runtime watchdog is configured
> +	  separately via SYSTEMD_WATCHDOG_TIMEOUT.
>  
>  endif
>  
> diff --git a/conf/distro/cip-core-common.inc b/conf/distro/cip-core-common.inc
> index da48b47f..d2fcb7da 100644
> --- a/conf/distro/cip-core-common.inc
> +++ b/conf/distro/cip-core-common.inc
> @@ -46,9 +46,20 @@ ROOTFS_IMAGE_TYPE ?= "${RO_ROOTFS_TYPE}"
>  ROOTFS_IMAGE_TYPE:rootfs-container-verity ?= "verity"
>  OVERRIDES .= "${@':rootfs-container-' + d.getVar('ROOTFS_CONTAINER_TYPE') if d.getVar('ROOTFS_CONTAINER_TYPE') else ''}"
>  
> +# Watchdog timeout in seconds that EFI Boot Guard sets. 0 means EFI Boot Guard
> +# does not touch the watchdog, e.g. because U-Boot or the kernel already
> +# started it.
> +WDOG_TIMEOUT ?= "60"
> +# Timeout of the systemd runtime watchdog. It is independent of WDOG_TIMEOUT:
> +# a watchdog that is already running must still be serviced. Set it to 0 to
> +# disable the watchdog completely.
> +SYSTEMD_WATCHDOG_TIMEOUT ?= "${@'60' if d.getVar('WDOG_TIMEOUT') == '0' else d.getVar('WDOG_TIMEOUT')}"
>  # Watchdog to service by initramfs hooks during lengthy operations like
>  # partition encryption or factory reset. In our integration, enabling
>  # fTPM/StMM implies a U-Boot-based firmware which may enable a watchdog early.
> -INITRAMFS_WATCHDOG_DEVICE ?= "${@'/dev/watchdog' \
> +# SYSTEMD_WATCHDOG_TIMEOUT = 0 disables the watchdog completely, including
> +# in the initramfs, so no device is serviced then.
> +INITRAMFS_WATCHDOG_DEVICE ?= "${@'' \
> +    if d.getVar('SYSTEMD_WATCHDOG_TIMEOUT') == '0' else '/dev/watchdog' \
>      if int(d.getVar('WDOG_TIMEOUT') or 0) > 0 \
>          or 'ftpm-stmm' in d.getVar('OVERRIDES').split(':') else ''}"
> diff --git a/conf/machine/qemu-amd64.conf b/conf/machine/qemu-amd64.conf
> index 748aaa33..6cec9b97 100644
> --- a/conf/machine/qemu-amd64.conf
> +++ b/conf/machine/qemu-amd64.conf
> @@ -13,5 +13,6 @@ USE_CIP_KERNEL_CONFIG = "1"
>  
>  PREFERRED_PROVIDER_factory-reset-helper:swupdate = "factory-reset-helper-efi"
>  
> -# when running without kvm (as in CI so far), 60 seconds might be to short
> +# when running without kvm (as in CI so far), 60 seconds might be to short,
> +# for the bootloader and for the watchdog serviced by systemd and the initrd
>  WDOG_TIMEOUT = "120"
> diff --git a/kas/opt/disable-watchdog.yml b/kas/opt/disable-watchdog.yml
> index 64695b83..56cc1a76 100644
> --- a/kas/opt/disable-watchdog.yml
> +++ b/kas/opt/disable-watchdog.yml
> @@ -13,3 +13,4 @@ header:
>  local_conf_header:
>    no-watchdog: |
>      WDOG_TIMEOUT = "0"
> +    SYSTEMD_WATCHDOG_TIMEOUT = "0"
> diff --git a/recipes-core/customizations/common.inc b/recipes-core/customizations/common.inc
> index 0fd3d4f8..016e558b 100644
> --- a/recipes-core/customizations/common.inc
> +++ b/recipes-core/customizations/common.inc
> @@ -19,14 +19,14 @@ SRC_URI = " \
>      file://postinst.tmpl \
>      file://ethernet \
>      file://99-silent-printk.conf \
> -    file://99-watchdog.conf"
> +    file://99-watchdog.conf.tmpl"
>  
>  CUSTOM_HOSTNAME ??= "demo"
>  WIRELESS_FIRMWARE_PACKAGE ?= ""
>  INSTALL_WIRELESS_TOOLS ??= "0"
>  
> -TEMPLATE_FILES += "postinst.tmpl"
> -TEMPLATE_VARS += "CUSTOM_HOSTNAME"
> +TEMPLATE_FILES += "postinst.tmpl 99-watchdog.conf.tmpl"
> +TEMPLATE_VARS += "CUSTOM_HOSTNAME SYSTEMD_WATCHDOG_TIMEOUT"
>  
>  DEPENDS += "sshd-regen-keys change-root-homedir"
>  
> diff --git a/recipes-core/customizations/files/99-watchdog.conf b/recipes-core/customizations/files/99-watchdog.conf
> deleted file mode 100644
> index 1f38c559..00000000
> --- a/recipes-core/customizations/files/99-watchdog.conf
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -#
> -# SPDX-License-Identifier: MIT
> -#
> -[Manager]
> -RuntimeWatchdogSec=60s
> -ShutdownWatchdogSec=60s
> diff --git a/recipes-core/customizations/files/99-watchdog.conf.tmpl b/recipes-core/customizations/files/99-watchdog.conf.tmpl
> new file mode 100644
> index 00000000..c75cae0c
> --- /dev/null
> +++ b/recipes-core/customizations/files/99-watchdog.conf.tmpl
> @@ -0,0 +1,8 @@
> +#
> +# Copyright (c) Siemens AG, 2026
> +#
> +# SPDX-License-Identifier: MIT
> +#
> +[Manager]
> +RuntimeWatchdogSec=${SYSTEMD_WATCHDOG_TIMEOUT}s
> +ShutdownWatchdogSec=${SYSTEMD_WATCHDOG_TIMEOUT}s
> diff --git a/recipes-core/images/swupdate-efibootguard.inc b/recipes-core/images/swupdate-efibootguard.inc
> index a9be514d..3a0c17c5 100644
> --- a/recipes-core/images/swupdate-efibootguard.inc
> +++ b/recipes-core/images/swupdate-efibootguard.inc
> @@ -13,7 +13,6 @@ IMAGE_INSTALL:append = " efibootguard-tools libebgenv0"
>  IMAGER_INSTALL:wic:append = " efibootguard:${DISTRO_ARCH} efibootguard-tools:${DISTRO_ARCH}"
>  IMAGER_BUILD_DEPS:wic:append = " efibootguard"
>  IMAGER_BOM:wic:append = " efibootguard:${DISTRO_ARCH}"
> -WDOG_TIMEOUT ?= "60"
>  WICVARS += "WDOG_TIMEOUT IMAGE_FULLNAME KERNEL_IMAGE INITRD_DEPLOY_FILE DTB_FILES EFI_ARCH EFI_LIB_ARCH UKI_FILENAME"
>  IMAGE_TYPEDEP:swu:append = " wic"
>  

Someone promised to write up an overview of the possible watchdog
scenarios and configuration needs. I guess we need that first before
touching the existing (incomplete) API.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
