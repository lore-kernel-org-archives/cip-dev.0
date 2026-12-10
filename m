Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.36])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25268.1796921100407526518
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:45:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=iMP+wqEt;
 spf=pass (domain: siemens.com, ip: 52.101.69.36, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gbcDrAdHIEI/OEFmAZSM8gQAVgUySO75Xbjd1U/uuoVQzqqDXwG8tsqK3iNnVyIOsvKRjOI90S6H8oV76A810fmnj6OyfgD27JLHGd76WUQ42qYQ2APTMOdJJNU7P6LBce+yRS4y62aGq6y0/oNt0Ap3FxFKESzCvwItyC8QO9iYVNN+ojy6TRJqLotybfFVYG+24fxa3aYrjG/js7x+DPO87dc/KJW+QP8EzCBKy9csyhmH+zIaZ0mitz3yo01SV1Vi/2xO+XbpuzRFHQLQxgybpmtm+m4TmHe+qrac4G4cFSf+rcdamz66RkRbIA05rZxib/O3aRO0LiGQtE8MEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tivGntiRx3Pxj+QbTdnnse843TtRe/fv8z9U9HH8vGo=;
 b=DwSNMJGUKcfjjRMuF1yUYtiIrvAJvW95LPmgIWsLr0VnmnIH4l+3tu4G0QAy+9VFrdTeCMdz4PKPZEo/0yHI09NvgEINj9HMY9tU2s7L9G3x527kPIrUYNECRaNZGMrtRLrb6BSTIDF2AtsR4Dd9gl8k+kVpKAFMQ2U6w4SmAENilSzp3SRiItkOAga8YxIP0qACoOYJnrZgCJNSoP3VbPoNLtINyltA+/KP+Dd/R928nd6XOkPMFaUZ1dYSzyE1TfSw8XrAXEK9HJdnxlBA6pXbr96XuMQn7pwKv5aG4yRjzVkznEvn/Lem/qagmJA4M/WlE4IYm53EmJRk4simdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tivGntiRx3Pxj+QbTdnnse843TtRe/fv8z9U9HH8vGo=;
 b=iMP+wqEto5Ai6IGlEv+UPK0G34VddUphrSm/oL+bKh8ag2nYNOAj5M3g5ZCW8nccVTACM9t5VMvCJ8NNS0yQNKLVZmlsn/cc8XNqgqoR/U+JTlXledQPvsmqCc0UH3qEh8ixS+X7Eh/x6ibpTjBj6RNXt3vAYYhFBJ39PfHsSOTgSP5IOyy7Y+RaFxvkIgPE4raGhFmKZaE4mYRPwclY+pPbApskBPro0lAJr21eu9p4vufbMBXklM/3CjStCP7qJ/5g3vhmdl0CpcbZe1uPo6I5nPvPPM+RuzJPKXZQ8lcK/i6ShYbaznUZ5xEqcz/W7RiANUpoLars2+5VNxBfwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by AM0PR10MB3249.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 10 Dec 2026 16:44:57 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:44:57 +0000
Message-ID: <6a075837-b104-4504-8480-e831ca9e0ae7@siemens.com>
Date: Thu, 10 Dec 2026 17:44:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 00/21] Add a dracut based initramfs
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0055.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::18) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|AM0PR10MB3249:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6f3cba51-a961-4ccc-a620-f9b9f2def70f
request-id: 177cfe50-e929-42cd-c319-08df56dcec87
X-MS-Office365-Filtering-Correlation-Id: 177cfe50-e929-42cd-c319-08df56dcec87
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|18002099003|22082099003|55112099003|10067099003|56012099006|261026140227099003|261026121527099003|261022115727099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021135927099003|261022075727099003|261009223027099003|261009221227099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: fpeEv0bkr3eY3gG1qbHGJgGNwMTkf+/X9OwKZcoF+ritFj2M3KUxYGVgJo8cobpa+hCy2y1wAD068Iv2+xO4h65soUkIEhrKJwbyIHLQldC2n9mRfFxojkWpvQtbEhWmxFb7y+gG8HaWqq4+KSpDVsSs1ZZgK48vlU7FHfjhWCf0eRXZlupPxi7YnOGeNTd13l56t53yyZvffrZdVUM4SvqyD1/TrXpGE7tLOOa07JgDBBCUu3xKq24tzBu1Tc/3fmDCcjCoBjNoE1qnczb02tO/8ryB+MCsl0RMGPR9JHkIfdLCorvX3fcQVZVQAZS051lePN9lWF7/sDJGKExQmJZX6IGrb43cZPtZmsYJ3bE9ByC+dkjCGc9HY/1TmI+DK73zv6p67dfhaHpL/4lsK+ybnyKkcABrhle4DAc3LeyNt2na8xM4kUsChl2xlj9CLVpEs60gYpzmjYUU7T/znfkRi5GQA5HID5H4J8QDXp1ZB3UuG06W9VBwaFS+VeM4Jzm0s2cOJcEG44tF3z+wIpNy7LjUC835vL3P2fediIpjFssdWfhMS25H6lXf8nki8fGpxlU6NbJK3xyGNzte4JRUyyQy52h9JGY9xMdDbXA/yS4/xE+n3SbEhx/SxeS8
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022115727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021135927099003)(261022075727099003)(261009223027099003)(261009221227099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0k1aFU5aFhkaXJYVmxlcTBjWC9qQ2FLSXl2N3NEaVRxYTBJMzRoNklNMGpx?=
 =?utf-8?B?OW45dDRKNUpnaGcvdWlDQVh4REZZRXFKUDRvL3I3YXhMRGlLc1Ziazg1T1Jw?=
 =?utf-8?B?a3RySnRqM0lNUXhwYmNReUxaQzVyd2pFRlNDSkJtbDdydXFWRzBZd3lIb0ZZ?=
 =?utf-8?B?TDBjSnp3emU5YWJSZHRyVkk5N3daVG1mVzFXRnlGNDZ3Y1p6Y1YyTWZlbXdz?=
 =?utf-8?B?b0RjbUV5TU5iZGdDWjJaRWdVMGdlYXVkdDJKTmxRT09OaGpiU0g0MUlKZUQz?=
 =?utf-8?B?MzZreHd1UXByRmkvNWtQenhlbmVETVBUL3JUYnNkQjZMYmpDYXBZdmdTQ3lT?=
 =?utf-8?B?SmZpTU0vdWJFUmZBVkxyVFhpTzkxWWpMWWxQSHkyWWVjSnRhNXliL1hhNnBV?=
 =?utf-8?B?dlJ3YkFjZmdVT1lsQ0dZYWV3ellhWUhwUmlVOHEvQ1lpWE84enNZMHczdE1h?=
 =?utf-8?B?NkxjVTNoSlZSWGJjdkpWYkdXa0lVaDIzQW9ENmF2Z1c2K1l3bzFGckZOQlQ1?=
 =?utf-8?B?WXpqMlNKNDJOSzBCYW5PQ1p5cElUakg2TUxrdDBDVGZKbTBaM0xlLzg1RFJ0?=
 =?utf-8?B?ejhrRUxMWmc3bnBpWjI4YWhqMzdxWUVjSjdhQ2loVmVFZVpIRjZ4Skk5VE9u?=
 =?utf-8?B?SzhuME1vaXZWUXBHb1hDK1ZQcXhzVm1ucEhCNE5JYzJxOEorU3BmSDhScUVJ?=
 =?utf-8?B?WC9wQk5aT0tRdmFUNEx5blEvUGlkRWNQWHhQY0wvNTBacW5IL00ybW02MS9K?=
 =?utf-8?B?amhmdkRWaGJGeFdNeGVTT3pWVUZsL1JkZ0ZTMFlhckE2VXRsU0duWXdVVzZY?=
 =?utf-8?B?L1VPUXZDc0FoQUFTVGlYWlF1eHRvbW8xTmphYnV5MmZ5emx0VHlaSG4yRTZM?=
 =?utf-8?B?RWM5NzFML1dXZXFLUktQRW9XUm5DdFJnMTlXZ2hXeCtJYXhJUVRqQW9OM2ty?=
 =?utf-8?B?MzNBVmUvWm5CNmVpYkZBVUorQWxncWVwb3doMVVhZlRHWlUxS05kbnNQZXJI?=
 =?utf-8?B?cXNreDQ4ckxvRVFqN1lUSHBKanZTaXFzeloxWXV1M011VXFiZ1pxQ29yVE8z?=
 =?utf-8?B?Q01qVnZMcGhYUG9GZjVpeldON0xxR0UrVmlDVHZ4MGM4SlpsYnFKbXZvSE9Z?=
 =?utf-8?B?Uk0vMkd1amVkWFNzYTFFU3orMmJyWGtXdlQvclJpQ1FFVVVDcjNGaklTV1ov?=
 =?utf-8?B?MjZ1ZVIyQzVpWStJWGFnTDdTTERmQ0ZPMjdUb0tjRTNNNlF1bWU2ZTh4d2o3?=
 =?utf-8?B?Q2h0K2E5VHYzdS95bk9FVGVvOGVmK2NhVnhFczlEZEVCTS9aeC9zVmVPZWJO?=
 =?utf-8?B?ayt1cjdjWmwzc2J5RTgyVnBCRWQ4OURPNFkreW1hemJQVkRXcWY2R2IyRFRN?=
 =?utf-8?B?cnFJc1p4N2JGM3hocml5WlVQbjZpc0V3bnlrZm5ieVBZcmkzZ0xlM2hRRVhu?=
 =?utf-8?B?Y3ZZZUppTzFXUlFqUjlQMmlsQ3hwUWhnUGJQL3JrTURNZlI5c1lUR2VKUS9U?=
 =?utf-8?B?bUxJRy8vK1JDb2JXb29kTHk4RXJ0UVJtNnR5VnlCNXlqcXRVOHZsbmZpb1RD?=
 =?utf-8?B?RVMyK2owMi9yR0dGeUFvaHk1SDA1MG1sWTdFSFlIa0RXQXZ1NjBzQ1M4cXVO?=
 =?utf-8?B?dkFQOWV6VWJFcVBEU29GZXkrdFJYU0w3UG9rc1ovb2U5dW85aXNKczF6Q21n?=
 =?utf-8?B?SHQrZDBaWGpsa0VGSnBDeW9JemJxeHZwRXB5RGdsMDFsYnAzbFlwSTBUWnRV?=
 =?utf-8?B?a0I0TEJ5ZlZZNXpVTmZpQzc2Qmg5ZEhmZ3JpeVF2RURaa085bElIeDM1Zm9K?=
 =?utf-8?B?cGt6MlErdHR2RzExVjViQVd1Um10Zm9nWWZvaGZKNlZvSC9rNjBLMERKTnV5?=
 =?utf-8?B?WWlERmRSVWRHWjFhamJFeGdJSTJKcmdGSkZrQzR4aEZKUU4wVWNXa3dGQ09U?=
 =?utf-8?B?NEhCay93UW9OSU1sTGhIOE4yTHpuK3J5anRWSEhTSy9DM0R6d3ZmNGZZNFZN?=
 =?utf-8?B?cVZMZ2tVblg0V3orVEpvVkRPdnI5TnJTeWY0OHBPRzFnOTEyekxIVXdEbklX?=
 =?utf-8?B?V0RSSnZTZ2h4dDB1UFZDK2R5WVB6SWw4M0FCbEpqN1c2QlduVXJPVnRUMkYy?=
 =?utf-8?B?Qm9Zai9TbFQzVUVDRkpjTWxnRmxmMW0yalN3eUl5Rm85RmRhTFdTbzJlckpK?=
 =?utf-8?B?a3M3KzlyN3c1RTVIelJiS0JGMjNlbUtjVW8vc0RxWkxhaGxxVERScjRFV0I0?=
 =?utf-8?B?bkFSdFpSRjdUMDZsQ0NHWVMwTis2U1h1dGVnU0Rxc1N5dkRIYTM2VTYxbW1M?=
 =?utf-8?B?aHI2RHZ0b01MbmhDb205QTBUTE9MTThYK3pEWFBXR3F3KzlWNjJpZz09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 177cfe50-e929-42cd-c319-08df56dcec87
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:44:57.1783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GDgPhhyVqMl3K6k15SGg+v0KBbA0NLftyxeXKNgOfxQI1G61eRanvEi/0LqcXs/5CcwwrMf40ZLAe3XMRTTCRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3249
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:45:02 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25336

On 26.11.26 11:29, Quirin Gylstorff wrote:
> This series adds a dracut based initramfs next to the existing
> initramfs-tools one. Debian forky switches the default initramfs
> generator from initramfs-tools to dracut; this lets CIP Core images
> move early and tests the dracut modules in advance. Trixie is the
> minimum release. It is selected with kas/opt/dracut.yml or in the kas
> menu and requires SWUpdate with the efibootguard-boot wic plugin.
> 
> The initramfs is built from the embedded-dracut-modules package
> (embedded-verity, -overlay, -crypt, -factory-reset, -watchdog,
> -sbcerts), which replaces the corresponding initramfs-tools hooks. One
> dracut-config-cip-<module> package per module writes the existing
> BitBake configuration to /etc/dracut-embedded/.
> 
> Supported with dracut: dm-verity root (with or without secure boot),
> overlay, factory reset (systemd FactoryReset EFI variable), encryption
> of data partitions (/var, /home) and, with kas/opt/encrypt-all.yml, of
> the rootfs partitions, separate home, secure boot key enrollment
> (embedded-sbcerts) and fTPM/StMM (TEE and fTPM drivers in the initrd,
> tee-supplicant if it runs in userland).
> 
> Note: the embedded-dracut-modules source is still fetched from
> gitlab.com/cip-playground/embedded-dracut-modules (branch main). The
> final location is pending a decision by the CIP TSC. This does not
> block the series: once it is decided, a follow-up updates SRC_URI in
> the recipe.
> 
> Not part of this series, to be done as follow-ups:
> - CI/LAVA coverage of the dracut paths beyond the secure boot boot
>   test: verity corruption, SWUpdate update and rollback, factory reset,
>   encrypt-all, a runtime watchdog check, and a /proc/cmdline check that
>   the dracut initrd was booted. Also encrypt-all with initramfs-tools.
> 
> Changes since v3:
> - Rootfs encryption (kas/opt/encrypt-all.yml) is supported with dracut.
>   The mountpoint / in CRYPT_PARTITIONS marks the A/B rootfs; the
>   initramfs-tools crypt hook understands the marker too.
> - Secure boot key enrollment (embedded-sbcerts) and fTPM/StMM are
>   supported with dracut.
> - New: VERITY_ON_CORRUPTION configures the reaction to dm-verity
>   corruption (default restart, panic with dracut). All efibootguard
>   wks files set panic=5, so a panic falls back to the other A/B slot.
> - New: SYSTEMD_WATCHDOG_TIMEOUT for the systemd runtime watchdog;
>   kas/opt/disable-watchdog.yml disables the watchdog completely.
> - The dracut-config-cip packages that depend on the machine are named
>   <recipe>-${MACHINE}.
> - qemu-arm64 doubles the crypt setup timeout, as encrypting the rootfs
>   with encrypt-all takes longer on the emulated CPU.
> - Dropped "qemu-amd64: load watchdog drivers early via force drivers"
>   and the Isar update it needed: CIP kernels build lpc_ich in, the
>   change was only required for Debian kernels, which build it as a
>   module.
> - "Fix expand-on-first-boot with separate home" is merged.
> - Review fixes, CI and documentation updates.
> 
> Tested on qemu-amd64 and qemu-arm64 (trixie, 6.12, erofs, secure boot,
> SWUpdate, separate home, factory reset, encrypted data partitions).
> Rootfs encryption (kas/opt/encrypt-all.yml) was checked on the
> qemu-amd64 initrd.
> 
> Quirin Gylstorff (21):
>   initramfs-crypt-hook: treat mountpoint / as rootfs marker for A/B
>   kas: encrypt-all: mark the A/B rootfs with mountpoint /
>   Add ROOTFS_CONTAINER_TYPE to wrap the read-only rootfs
>   efibootguard-boot: derive root mode from ROOTFS_CONTAINER_TYPE
>   efibootguard-boot: look up verity and uuid env by image name
>   read-only-rootfs: check ROOTFS_CONTAINER_TYPE and secure boot settings
>   read-only-rootfs: do not mount LABEL=var from fstab with dracut
>   customizations: make systemd watchdog timeout configurable
>   embedded-dracut-modules: add recipe
>   dracut-config-cip-*: add build configuration packages
>   factory-reset-helper-efi: use systemd FactoryReset variable with
>     dracut
>   efibootguard-boot: emit systemd verity cmdline for dracut
>   efibootguard-boot: disable the dracut emergency shell
>   cip-core-initramfs-dracut: add dracut initramfs
>   read-only-rootfs: do not install home.mount with dracut and encryption
>   ci: Add dracut build
>   Kconfig: add option to generate initramfs with dracut
>   doc: document dracut initramfs
>   wic: reboot on kernel panic with efibootguard
>   verity: make the reaction to corruption configurable
>   qemu-arm64: double the crypt setup timeout
> 
>  .gitlab-ci.yml                                |  69 +++++++-
>  Kconfig                                       |  41 ++++-
>  classes-recipe/read-only-rootfs.bbclass       |  72 +++++++-
>  classes-recipe/swupdate.bbclass               |   2 +-
>  classes-recipe/verity.bbclass                 |   8 +-
>  conf/distro/cip-core-common.inc               |  45 ++++-
>  conf/machine/qemu-amd64.conf                  |   3 +-
>  conf/machine/qemu-arm64.conf                  |   6 +
>  doc/README.dracut.md                          | 162 ++++++++++++++++++
>  doc/README.factory-reset.md                   |  59 +++++++
>  doc/README.secureboot.md                      |  39 ++++-
>  doc/README.swupdate.md                        |   2 +-
>  doc/README.tpm2.encryption.md                 |  19 +-
>  kas/opt/disable-watchdog.yml                  |   1 +
>  kas/opt/dracut.yml                            |  20 +++
>  kas/opt/ebg-secure-boot-snakeoil.yml          |   2 -
>  kas/opt/encrypt-all.yml                       |  10 +-
>  kas/opt/verity.yml                            |  18 ++
>  recipes-core/customizations/common.inc        |   6 +-
>  .../customizations/files/99-watchdog.conf     |   6 -
>  .../files/99-watchdog.conf.tmpl               |   8 +
>  recipes-core/images/swupdate-efibootguard.inc |   3 +-
>  recipes-core/images/swupdate.inc              |   2 +-
>  .../cip-core-initramfs-dracut.bb              |  54 ++++++
>  .../cip-core-initramfs/cip-core-initramfs.bb  |   5 +-
>  .../dracut-config-cip-crypt_0.1.bb            |  97 +++++++++++
>  .../files/embedded-crypt.conf.tmpl            |  16 ++
>  .../dracut-config-cip-crypt/files/postinst    |  18 ++
>  .../dracut-config-cip-factory-reset_0.1.bb    |  43 +++++
>  .../files/embedded-factory-reset.conf.tmpl    |  11 ++
>  .../dracut-config-cip-overlay_0.1.bb          |  48 ++++++
>  .../files/embedded-overlay.conf.tmpl          |  12 ++
>  .../dracut-config-cip-verity_0.1.bb           |  46 +++++
>  .../files/embedded-verity.conf.tmpl           |  10 ++
>  .../dracut-config-cip-watchdog_0.1.bb         |  36 ++++
>  .../files/embedded-watchdog.conf.tmpl         |   9 +
>  .../dracut-tee-supplicant_0.1.bb              |  28 +++
>  .../dracut-tee-supplicant/files/install.sh    |  12 ++
>  .../files/installkernel.sh                    |  10 ++
>  .../files/tee-supplicant.service              |  26 +++
>  .../embedded-dracut-modules_0.1.bb            |  24 +++
>  .../files/local-bottom-complete               |   7 +-
>  .../files/local-top-complete                  |  21 ++-
>  .../initramfs-verity-hook_0.3.bb              |   3 +-
>  .../factory-reset-helper-efi_0.1.bb           |   3 +
>  .../factory-reset-helper-file_0.1.bb          |   3 +
>  .../wic/plugins/source/efibootguard-boot.py   | 129 +++++++++++---
>  wic/bbb-efibootguard.wks.in                   |   4 +-
>  wic/beaglev-fire-efibootguard.wks.in          |   4 +-
>  wic/de0-nano-soc-efibootguard.wks.in          |   4 +-
>  wic/ebg-signed-sysparts.inc                   |   4 +-
>  wic/ebg-sysparts.inc                          |   4 +-
>  wic/hihope-rzg2m-efibootguard.wks.in          |   4 +-
>  wic/qemu-arm64-efibootguard-secureboot.wks.in |   2 +-
>  wic/qemu-arm64-efibootguard.wks.in            |   4 +-
>  wic/qemu-riscv64-efibootguard.wks.in          |   4 +-
>  wic/rzt2h-evk-efibootguard.wks.in             |   4 +-
>  ...i-am62px-sk-efibootguard-secureboot.wks.in |   4 +-
>  wic/ti-am62px-sk-efibootguard.wks.in          |   4 +-
>  wic/x86-uefi-efibootguard-secureboot.wks.in   |   2 +-
>  wic/x86-uefi-efibootguard.wks.in              |   4 +-
>  61 files changed, 1231 insertions(+), 95 deletions(-)
>  create mode 100644 doc/README.dracut.md
>  create mode 100644 kas/opt/dracut.yml
>  create mode 100644 kas/opt/verity.yml
>  delete mode 100644 recipes-core/customizations/files/99-watchdog.conf
>  create mode 100644 recipes-core/customizations/files/99-watchdog.conf.tmpl
>  create mode 100644 recipes-initramfs/cip-core-initramfs-dracut/cip-core-initramfs-dracut.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-crypt/dracut-config-cip-crypt_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-crypt/files/embedded-crypt.conf.tmpl
>  create mode 100644 recipes-initramfs/dracut-config-cip-crypt/files/postinst
>  create mode 100644 recipes-initramfs/dracut-config-cip-factory-reset/dracut-config-cip-factory-reset_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-factory-reset/files/embedded-factory-reset.conf.tmpl
>  create mode 100644 recipes-initramfs/dracut-config-cip-overlay/dracut-config-cip-overlay_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-overlay/files/embedded-overlay.conf.tmpl
>  create mode 100644 recipes-initramfs/dracut-config-cip-verity/dracut-config-cip-verity_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-verity/files/embedded-verity.conf.tmpl
>  create mode 100644 recipes-initramfs/dracut-config-cip-watchdog/dracut-config-cip-watchdog_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-config-cip-watchdog/files/embedded-watchdog.conf.tmpl
>  create mode 100644 recipes-initramfs/dracut-tee-supplicant/dracut-tee-supplicant_0.1.bb
>  create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/install.sh
>  create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/installkernel.sh
>  create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/tee-supplicant.service
>  create mode 100644 recipes-initramfs/embedded-dracut-modules/embedded-dracut-modules_0.1.bb
> 

I'm afraid AI makes things too complex now: Please split up into at
least two series, one doing refactorings of the existing infrastructure,
also documenting those breakages of existing layer interfaces, and the
second one adding dracut as new feature and alternative implementation.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
