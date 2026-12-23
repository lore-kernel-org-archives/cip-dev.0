Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9744.1798030290420164608
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 04:51:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=nr7RftpY;
 spf=pass (domain: siemens.com, ip: 52.101.70.29, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TCD9jgtuEakDIAErE237GTQALFWf0vwXxQbnoItxbnC99A7fmwyroLxcOF5Jp41ug5EbUWlQT0QN15ZgNpBEuxzeq9ilim7ZaBeTGie2jFzJgcN04lbeDLgcc99OGCBd1OiGyMKtGdm472GBFtR5JB4WRmOMwkHl0kqL2o3dTc1b7hFeAeuHfFvriqySSyR0qGWRaoy4X0MFY9NESp3j2mCn6muGEdy+IBFYbkk6HYrradaMoSEd0iyIsoSVsHubnFSQ3bsaPGO1rNdXVI+USE6Mx69wMIkp4nHNBAluEtzsW4UV6+IykX18NVcDPJCUvNvfmCGCZUYyypC80gWiyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f+k0m89mjCNx9Si+iFOu3rxMgwhBuotTjLf38WHazXo=;
 b=hnmdRYEbpHt3UAS3y223Vl4V1+x8crsDHOGo3ImzSXP77khkFmOn7B9pRziezLrhkYOHoCGtHoEf4yzEeXKEM3EKawDM7kPCHR6OQ8rnUgyA0zCb4BCiK5TTn79BtQp9+XaTuTKD/ZAvxzBxZxs5ELksQuO700GpRMrXSMNABohxauHjT6VWqEiigj8t9KUsTaMdNJ2jQmKyfVQ9HpIEzcvB/p0M2kC6kg3luIyghZ/EFr3tX6OsbjTYRjtswDIz0oJYMmH5VBInKegSA6/4YsJiFy7oAvXGJ+ajWqASExdEZvsa9Ln02kTdX4eW3YU29kVj4Uzm6bMydHkUPV9Thg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f+k0m89mjCNx9Si+iFOu3rxMgwhBuotTjLf38WHazXo=;
 b=nr7RftpYzdo3QCj3J/DJYS/18fGgTccjb+KMTXyVqNH/JQEPwAK79xU0z4WsorBEeFzEWSMmojO6xK6W+t3UutLu81ROn7S4X0BsXF6sz5358SGU5aSaQxNS62FAmt13grEoR1Q6onGoFfLBg8HDEPLpXfaQyJTd2ZfENz+KIGbmgGqZCoj3kQ3Gk4Ux0/5gJ0kNm6VMDyOMyZaqfmoqeIhkxcy10XlU/5hp5dDMFlwCPsPx+vorkgllIUjd75gSfbLsnR7uCLIl+1FU73XIYlDkUxvJ0yNov0+xLHKPYNJroR+BWPeTiWMINoglPRtPktwDFLgE/PLEET4xFinAlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AS8PR10MB7971.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 23 Dec 2026 12:51:27 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:51:27 +0000
Message-ID: <7da12e9e-cca6-451a-82e5-6864dd1f9033@siemens.com>
Date: Wed, 23 Dec 2026 13:51:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2] Check for sign_script with
 exec_cmd
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
References: <20261222135419.247944-1-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261222135419.247944-1-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0240.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::19) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AS8PR10MB7971:EE_
X-MS-PublicTrafficType: Email
client-request-id: bc7eb132-edbd-479e-8bac-59f0a30d2304
request-id: 536dd9c1-9d8f-4d2f-e7bd-08df60f3752a
X-MS-Office365-Filtering-Correlation-Id: 536dd9c1-9d8f-4d2f-e7bd-08df60f3752a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|261028144727099003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261021123027099003|261022115727099003|261026140227099003|5023799004|11063799006|6133799003|18002099003|55112099003;
X-Microsoft-Antispam-Message-Info: gI0PoFwC0VomlhN8JLOjIAkXO7UzevUmgPl2gp5VjLVWTeosPxfxARuiQ/d/q051YGud26mdLGtXRJq4MollU7TnSxpaAetkhEBfZOaihoRRJH2MAd5i/toWnc96+plnykKhEc4hVNXUZ077mJSOSi8zZOt1VDxBhZrFhnST+HcCq2bCnN9JvhItOz581NoufmKp7vy60ed9DgIt2jRQLPw6bXaxIJ4A+9yEWBUNX1JWy/hPsRmbRvb08ha9ySpAz9lLe3lgnm3mzot3vnNLrMczMmb1mxt4D6YDjV7KwJbaASf0Znl59KjLtGbzyoWk98nfNbZixKiCtuA3TWMSlCJSlBWPfEHVdWtuXMiT7h4BI9qT1/4ODxFy9Nc0QME0Hb6eWOxkxvRWf+E1KUKAiimWRzZ/rdXd0Lrh5i4PvAfE817jHR6JTxdDkVreBZT7/M7ROBBM75s0vNqKAk7pyFxFrH2S/GtGPZukCg/BJ1uQeYc7kldq4LLBWEBGDgxsWWgr5bPIAz/TZkeQX8GUYaHm/o5lAC3JZR2rxxx46x0C639Z/WfIyINBZ5vHiQjVpuLnrbGQiTI4p5pVpGGIDRq030zynrbF20NMwD3cZjpUW18bcTq+53CeD0bmjO2qnldiYDV2rz2yBlJiqVL4ZeRDNa7qBxG0tRPQ0wxTGsQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261028144727099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022115727099003)(261026140227099003)(5023799004)(11063799006)(6133799003)(18002099003)(55112099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0RxbGRzVnBoMGdMQ2FWelB0Y1VUaEFzNVQ2T1JMUk1tZUdtbStBWEFValpF?=
 =?utf-8?B?cHBqSkQzbERPc2Y2MnNVUVlyUTBxN3V2THkwOHdoQ0FkMHpKNiszcHJFSmhy?=
 =?utf-8?B?Y1k5Nm94MlFUSFN6cGJHTm4xQ0NJNk9WSnFhR01jQ0lOL0UwSEQzcUVlTlJR?=
 =?utf-8?B?aHhPTDRrVG1CWXNYYThhS2c5a0lWczlsOXRlcVhmcmRJMXI1amdva1NWQlVv?=
 =?utf-8?B?QTNhVEJVYWtobWV0YkduZTR0WHpuMEJWMkdCa050bFd5STk1MHc4Y1dqQThR?=
 =?utf-8?B?bmRmUEZ5K2p0cThQS3NLK2lTbjVYZW55bm53bEcySWh0dGVUdmFzRm9NVWQ3?=
 =?utf-8?B?NC94clpvR0x5bm1hQ3poSTA2K2x6b2Vib3RRUEQ0eU45bjZTRGZra2tIYkFG?=
 =?utf-8?B?ZmllUnR4cmlBa3RRQVllZ1g4QVgwRnRYZ3hJQktpVGVudUtkZVFvcGlCYzhM?=
 =?utf-8?B?eXY5WTM5VmFvL2k4bWs5U0MyK0pWU1pTWG9Ic3VUOTFjZ3ZvQnJINUlaaUpH?=
 =?utf-8?B?YVIxcUNFSWNZYUgwM0pqMUpERlp0RkszSHBUa0M4WEp3QnpEem1ZWG9pRW82?=
 =?utf-8?B?SEJDNDVqdExNKzZOempuNk53Z084TCsrZVFvL3dZZDlJU1NYRVBueFhBZU1k?=
 =?utf-8?B?REVEWHE4VHlaTGNTWktLSFBqYnkrQVBFaDNJcFZiSU4raXBMbXErNFYxSmhV?=
 =?utf-8?B?cUwvQ24zbm1CZkJoRVE5RXQyZGNHQmpDMUF4ckkrTWlPU3ZBNUdNaGg3TElT?=
 =?utf-8?B?aFJTaUkvQ0RhU1F2aGF3TFkrcjZ5eGdlejJKaFBUMkk4MmJrUTJXRVk4akNu?=
 =?utf-8?B?OHFvdEd6L0pxUTlpZlpEOGxWWEtwTUh1Nng2NWZOUlZlR1J4NjJmZFJzbk5i?=
 =?utf-8?B?NVBUMnNtVVFEYVZ5Nk14SzN3ODgzT3FSRi9zU2tjeXNDUk91b1NjWWNCS01r?=
 =?utf-8?B?cWVrZWN5WmZmVjh5Y0wrYThWamlsdVBYQytsbVdOK050aFUxRkNNaTV2RGNF?=
 =?utf-8?B?MzdwcUxwdy9qTXN0cDhUb3RHcGRNNWhzR1RpeFhOdE9QNVVGUW9wSFZFU0ds?=
 =?utf-8?B?WW5vdi80WWlqWnRIMytxZlpJSE50ODJMNmpiRUdTUXFHU3Q0eU5CS3BFK2h5?=
 =?utf-8?B?NGQwRGVtb0krR09DK3VJYlpEZERkNlovMzBaeGVid3dzb1pYQTU3d2s4YlFw?=
 =?utf-8?B?NnlUS2x0UmxreWQwbHh2cXlDREV4czNXZ0J5NEpYUE93WXgzUlNXM1N1Qmk3?=
 =?utf-8?B?YVU4L1g1RDUwQlQ1MVVhZFJaQzBJenk5VGU3NFhzOGtZaUx4bEJMN0NVZ1Ez?=
 =?utf-8?B?ZlBkVlJuR3NYRklyNmJucDI2ajZrTko3cU1qOWg2ZFZ6MEJ3cnkzNjlsMWxH?=
 =?utf-8?B?YzZDc2k0ZnJhM0tzZGJEeWVjT2NYeitZaFhCckk0YTU5RFZZM2IwV1VHbFA0?=
 =?utf-8?B?bmNUUkVhb2pMVHRqYTdNZEU1K0VxR3k2eUFFOGhHb1JVOFVwaUw4d3U1M0lD?=
 =?utf-8?B?NXJIaGNHc2pKTWFCVnc4MkJwYitGZWpEZW9VdDBsaEROSDZQc2Z0R1BtNXQ4?=
 =?utf-8?B?QWZSdk96NUx1MFVJUjdmV0hXcGMrUGZRclZZdDBwNEF1MFFzN3UzOERqVzJL?=
 =?utf-8?B?ai82QkZOR0REL2ltVFRvRkh6VkdNQ2FCUjlDcERUOU9JanFkT0NNaC9nYUIx?=
 =?utf-8?B?Mjc2aHlqd0xNQU5ndktFdEpmKysxaC9Gc1Q3d0dOdEQyODN3cnovL2QxVzZy?=
 =?utf-8?B?alUvTHFGMEQ2cHJ4UXFmN0hvR1MxZll5R1pxam9jakxZZml3M3BEYmpqMFp6?=
 =?utf-8?B?WklDL1R3Uy8xeTgzTmtkM055ZjlhR2ZZdGJkdGxZbTVvTkNGb21oUW1KL3V2?=
 =?utf-8?B?OTRmSENhMzFRdmxUQmY4WXNQNWFPd09DcitOR1RCd0lkanJRQ3lsdVYxRzN5?=
 =?utf-8?B?SThrVGZ4ZEl1d0tOVzlJZ3phVS81U2R6L3FyQWFJcm5rZUZETnRpTjFoK2Fl?=
 =?utf-8?B?Mm16bzRVdEgrUTRLZ2kybmtlKzBMRElBMkRxYlFMeVpwU3lZMHg4cVdKelBB?=
 =?utf-8?B?anRSU3BSaDRmNXBjQjVteWdCMGZwSmlzNStBOVJ4QUZld0IvMjkxVXlJZnJJ?=
 =?utf-8?B?RHkzV3QzcmF1QllUQWtOT0dsS3ZRZnpBUThFTE1wT09BYVhuS0RsTzVXRzNw?=
 =?utf-8?B?Vm9RTStYRnY5VkgzZXpqT0JkNFh1OFZjYkU0YkpRVXRhczZhSXJOenpIY1dp?=
 =?utf-8?B?YXhqbEVZUzl3M3d1WjEvZVpZKy9ldzk1N2RaRWdzMlJUbXNQaCtYSUx4Zm1z?=
 =?utf-8?B?R2FYekEwcEZNaG95UVU5RUtZdVA2eUh4NXFPZEpoRDZqMlh4YjVHUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 536dd9c1-9d8f-4d2f-e7bd-08df60f3752a
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:51:26.9736
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 15kdCV5zeETCPzlfZEq35P9oC96S/lGj2Tz3tSoZUF80cIAQb3j8gchk7oQe3nG242KdCVjKXJoO/436Ch2gtg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7971
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 12:51:40 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25487

On 22.12.26 14:54, Quirin Gylstorff wrote:
> This is in preparation for moving wic to the host as os.path does
> not check the native rootfs and therefore the following error occurs:
> 
> | INFO: Creating image(s)...
> |
> | ERROR: Could not find script /usr/bin/sign_secure_image.sh
> ERROR: Task (/work/build/../../repo/recipes-core/images/cip-core-image-security.bb:do_image_wic) failed with exit code '1'
> NOTE: Tasks Summary: Attempted 370 tasks of which 312 didn't need to be rerun and 1 failed.
> 
> `exec_cmd` was used to allow compatibility with Isar < 1.2 and the new
> bitbake 2.8 version.
> 
> Signed-off-by: Quirin Gylstorff <quirin.gylstorff@siemens.com>
> ---
> 
> Changes since v1:
>  - use exec_native_cmd instead of exec_cmd to check for the sign_script in the native sysroot
>    this has currently no impact on as exec_cmd also checks the
>    native_sysroot but it is more explicit and future proof to use exec_native_cmd
>  - drop whitespace at end of file
> 
>  .../wic/plugins/source/efibootguard-boot.py   | 29 +++++++++++--------
>  .../wic/plugins/source/efibootguard-efi.py    | 21 +++++++++-----
>  2 files changed, 30 insertions(+), 20 deletions(-)
> 
> diff --git a/scripts/lib/wic/plugins/source/efibootguard-boot.py b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> index ca97d7d7..bc11b378 100644
> --- a/scripts/lib/wic/plugins/source/efibootguard-boot.py
> +++ b/scripts/lib/wic/plugins/source/efibootguard-boot.py
> @@ -37,7 +37,7 @@ import logging
>  msger = logging.getLogger('wic')
>  
>  from wic.pluginbase import SourcePlugin
> -from wic.misc import exec_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
> +from wic.misc import exec_cmd, exec_native_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
>  
>  class EfibootguardBootPlugin(SourcePlugin):
>      """
> @@ -104,7 +104,8 @@ class EfibootguardBootPlugin(SourcePlugin):
>                                                            kernel_image,
>                                                            initrd_image,
>                                                            dtb_files,
> -                                                          source_params)
> +                                                          source_params,
> +                                                          native_sysroot)
>              boot_files.append(boot_image)
>          else:
>              if dtb_files:
> @@ -136,7 +137,7 @@ class EfibootguardBootPlugin(SourcePlugin):
>                  source_params.get("revision", 1),
>                  wdog_timeout
>              )
> -        exec_cmd(config_cmd, True)
> +        exec_native_cmd(config_cmd, native_sysroot)
>          os.chdir(cwd)
>  
>          boot_files = list(filter(None, boot_files))
> @@ -216,7 +217,7 @@ class EfibootguardBootPlugin(SourcePlugin):
>      @classmethod
>      def _create_unified_kernel_image(cls, rootfs_dir, cr_workdir, cmdline,
>                                       deploy_dir, kernel_image, initrd_image,
> -                                     dtb_files, source_params):
> +                                     dtb_files, source_params, native_sysroot):
>          efiarch = get_bitbake_var("EFI_ARCH")
>          if not efiarch:
>              msger.error("Bitbake variable 'EFI_ARCH' not set, exiting\n")
> @@ -249,23 +250,27 @@ class EfibootguardBootPlugin(SourcePlugin):
>                  cmd += ' -d {deploy_dir}/{dtb_file}'.format(
>                      deploy_dir=deploy_dir,
>                      dtb_file=os.path.basename(dtb))
> -        exec_cmd(cmd, as_shell=True)
> +        exec_native_cmd(cmd, native_sysroot)
>  
> -        cls._sign_file(signee=uefi_kernel_file, source_params=source_params)
> +        cls._sign_file(signee=uefi_kernel_file, source_params=source_params,
> +                       native_sysroot=native_sysroot)
>  
>          return uefi_kernel_name
>  
>      @classmethod
> -    def _sign_file(cls, signee, source_params):
> +    def _sign_file(cls, signee, source_params, native_sysroot):
>          sign_script = source_params.get("signwith")
> -        if sign_script and os.path.exists(sign_script):
> +        if sign_script:
> +            try:
> +                check_for_sign_script_cmd = f"test -f {sign_script}"
> +                exec_cmd(check_for_sign_script_cmd, as_shell=True)
> +            except WicError:
> +                msger.error("Could not find script %s", sign_script)
> +                exit(1)
>              msger.info("sign with script %s", sign_script)
>              orig_signee = signee + ".unsigned"
>              os.rename(signee, orig_signee)
>              sign_cmd = "{sign_script} {orig_signee} {signee}"\
>                  .format(sign_script=sign_script, orig_signee=orig_signee,
>                          signee=signee)
> -            exec_cmd(sign_cmd)
> -        elif sign_script and not os.path.exists(sign_script):
> -            msger.error("Could not find script %s", sign_script)
> -            exit(1)
> +            exec_native_cmd(sign_cmd, native_sysroot)
> diff --git a/scripts/lib/wic/plugins/source/efibootguard-efi.py b/scripts/lib/wic/plugins/source/efibootguard-efi.py
> index f84c61a7..f62a82e9 100644
> --- a/scripts/lib/wic/plugins/source/efibootguard-efi.py
> +++ b/scripts/lib/wic/plugins/source/efibootguard-efi.py
> @@ -38,7 +38,7 @@ msger = logging.getLogger('wic')
>  
>  from wic import WicError
>  from wic.pluginbase import SourcePlugin
> -from wic.misc import exec_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
> +from wic.misc import exec_cmd, exec_native_cmd, get_bitbake_var, BOOTDD_EXTRA_SPACE
>  
>  class EfibootguardEFIPlugin(SourcePlugin):
>      """
> @@ -137,7 +137,8 @@ class EfibootguardEFIPlugin(SourcePlugin):
>          signed_bootloader = cls._sign_file(name,
>                                             bootloader,
>                                             cr_workdir,
> -                                           source_params)
> +                                           source_params,
> +                                           native_sysroot)
>          cp_cmd = "cp %s/%s %s/EFI/BOOT/%s" % (cr_workdir,
>                                                signed_bootloader,
>                                                part_rootfs_dir,
> @@ -166,19 +167,23 @@ class EfibootguardEFIPlugin(SourcePlugin):
>  
>  
>      @classmethod
> -    def _sign_file(cls, name, signee, cr_workdir, source_params):
> +    def _sign_file(cls, name, signee, cr_workdir, source_params,
> +                   native_sysroot):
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
>                                               signee=signee,
>                                               cr_workdir=cr_workdir,
>                                               work_name=work_name)
> -            exec_cmd(sign_cmd)
> -        elif sign_script and not os.path.exists(sign_script):
> -            msger.error("Could not find script %s", sign_script)
> -            exit(1)
> +            exec_native_cmd(sign_cmd, native_sysroot)
>          else:
>              # if we do nothing copy the signee to the work directory
>              work_name = name

Thanks, applied locally for post 1.14.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
