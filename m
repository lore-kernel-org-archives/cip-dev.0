Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25342.1796921392796499001
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 08:49:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=Y0gdPefB;
 spf=pass (domain: siemens.com, ip: 40.107.159.1, mailfrom: quirin.gylstorff@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nUH9ag1OpYqmJGfe4jAmOhFqPVpUgKyRzlWbSvoBEyUSofhsUnxoPO8fWYnB08QCZ8W9tmtFWE1URM+z6CsjY0UDL76XIcxPgkus4zQpXonEttJozq5C7ciYDS3BJMYEpog9RbPoE7XKSEvDhSrITEjPxf4vkz+Jv5zoZYnuvFlEc/bPH5BG2hPYs4prCpeQgRv96pbOdwbUAwrgxRH2zRJrnKHbl+jL9ZmFEYvty2CQgGnOpJ+7KellMgZXsBrXdK8puEb294gkshQzmawQXhkj19wD8wurJHHANQgMEhG2rCI6rIIHoyJQsnN8tXWodGvVW8RCgY2sXm51rnwKUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B61io39Wz2iXch8SrosrXc3vXZjsIAdMq58aUHf+K6Y=;
 b=wLFGj8zWzC09Hi3w9SVieABCt91qk7lhFFddgJsE/QtXbc612kFGSGFlc7uq2SvNpMow56HPW8FYaIhIitTJgBJwnWG5boO28UBCrKr7ZLgo7rtIyiKn2uelBo9kctPEBEaLxydJF1uRzl08JPTY/jiYoqOxo/qnJmXK4jIZaKFNBB6iFHcc7K9Ccp/EDY9KqS0zK8M9QUi3qMpuD3SA+rZKdY+30erpAcJglbEAGiGH0OyGuapA1yxD4uv9as6y09SOn2sXOt/IcE+Aq7EDDd2twtKJ1mqWXqTT2HpvMp6nygHn5Jm4/wGnyzrVlKPLy8JpFtXOcYCN64BGDrLPvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B61io39Wz2iXch8SrosrXc3vXZjsIAdMq58aUHf+K6Y=;
 b=Y0gdPefB6Kfj6mZecbbgjuP6uox6L7LOVCtMBzb0UVoSbWWjm410nJdLySsR2kXaPlw3/yrrvOdCj4Y7AWeBLoZ7kURwunSGGbE9OLi3ifwilHKSlK1MZ5ZmBgKvnGva5wvUrTW7NGOxe30tJJ6+m6lHaKA2gUmrqNYQ1BzN/WlaLRTgmIzsiobVYQhjH3W28dnaOD2jvPo4xF4/l/fwwMN63cJbDdQBmGk1uEBmfGK31e+SfCEFkY0RBLKbs1fS4qQhV27rVFpkUfAQb5128zY30LsrDn/IbfZGsUqeougnEO6sammc1Gq3p4ykYa/lhUVS582f9eouSOXb3OTs0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:113::12)
 by DU0PR10MB7973.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 16:49:48 +0000
Received: from DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001]) by DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ae26:d131:7cff:4001%2]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 16:49:48 +0000
Message-ID: <80dcac5f-3ea8-4518-aefe-057d638ce965@siemens.com>
Date: Thu, 10 Dec 2026 17:49:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH v4 00/21] Add a dracut based initramfs
To: Jan Kiszka <jan.kiszka@siemens.com>, cip-dev@lists.cip-project.org
Cc: felix.moessbauer@siemens.com
References: <20261126103007.2922985-1-quirin.gylstorff@siemens.com>
 <6a075837-b104-4504-8480-e831ca9e0ae7@siemens.com>
Content-Language: en-US
From: Quirin Gylstorff <quirin.gylstorff@siemens.com>
Autocrypt: addr=quirin.gylstorff@siemens.com; keydata=
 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
 Z2NBPBZUysw=
In-Reply-To: <6a075837-b104-4504-8480-e831ca9e0ae7@siemens.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0067.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::18) To DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:113::12)
Return-Path: quirin.gylstorff@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR10MB3178:EE_|DU0PR10MB7973:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37e4c1f7-dac7-490c-990d-cee60cf25e52
request-id: 9b85cbb7-62e0-48cb-4f6c-08df56dd99d7
X-MS-Office365-Filtering-Correlation-Id: 9b85cbb7-62e0-48cb-4f6c-08df56dd99d7
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|261022115727099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261009221227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: GKPOowJCOffzpfANsM1GgmP3vxQ381Bt0Imj0zMoJ7dlRcGmWipTYkQxrNygPlhKfQrDQDxq0pJG6efLMU/PGyFA72LdL0Avk8QtryjZ0EqLTjXsyU53IcRqa44PBHnxmIborGvVMitK7JZ4gwraAE/yGgciZZwRsSL0s/tJI+htBJvkj+MK/+OLjAvHKrEWVZDcreO2+NCr5LaSFyVeXxKmUYRRZJD5b0BsKsnCZMP0CjTQ1NFTidmZa4R6H5hmull1h0mKpwcHQs3TLa70AjusAKOekrbvWAO4bePyD81Q84jq+m5w2ydnnULv5RVz6EEvEFDRCSueiNHOqjsWg1QDWWydTgsWNBnbtikLPYhpvtBvV8ySFiU7FfIcAYF9+/HhuUdfrlQrH8Fug5tT72fc34THKxlkgOuEtTohR+i+y4ONPlejSNJHjX/Hwn0CGckvOD97KC+dCnlNum+alcHP+NrzNVeW8yqZDPcA6nJ1ZZtkjvj1CWJrYu28ic2szVg41/KjsNQVm3iisEXkwpSVF5u01zqwiAGJIFFnSAnItSVxHKiH4qdnE9rtT1LZXGvgCmX4bwb4GQU3Uu92xt4HwQtpTlw6Bet6QLjoYDlozVQLSY271tLsBwOmsUBt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(261022115727099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ejJaZlBNcFBJQmk0d1BKdE5YY3RaNHJRbDZUUUdneDJsQVRvcnBJL2gxNlJi?=
 =?utf-8?B?YU1jbEFvS00zNElDVXV0NEVNQlo1YnBIMXpwM0pRU1lTcllLNk14NDhsVVNM?=
 =?utf-8?B?YU5tN1R6V25MRXg0RU1jUkxQZTJDS0cvN0E3aitCV3E0cEZBOHcwRFEyUi9Z?=
 =?utf-8?B?VzFSaWtjeGlpdzJiK3JTV1hNcUZZbmcrek44UWlZaG5yVTllWFZTT0lQbEJv?=
 =?utf-8?B?MkFQUWFqeGJ5VEJVQjgrOWRtZThQUGRNOW5PQnhWTkZ4Nk51amRRWHRVd1c3?=
 =?utf-8?B?WGRPRUJHamp3SkZrcy85enVJMERzaUppdGFKb2dydlRFOGVXWDVRM0lJTWYv?=
 =?utf-8?B?R2ZHMm81dEFxZHhmWTdQWmdpa3lrWit1WmVPczdML204NkYxeVZKU3ZZWVVD?=
 =?utf-8?B?cXZ0MWZHN0xVcTZRMkRPK0pmclFNQm5rN3NRU3VpR25FM2pCTzdzcUJ3dTRp?=
 =?utf-8?B?NmQ4TFR2QS9IR2JPYy9pbkVrOXpaMTUrcHlmKzROWXdXQXlMYmQ5am5mNUZZ?=
 =?utf-8?B?S1k1dkx1a1V1TThjM2dFUkpNdEVibjFWRk1TWHNFOWYzTUx5L25xNldlbjZm?=
 =?utf-8?B?ZHBmMG1QOXJkV0ZCYmhXcThkMm1NU1JlMDZUc3Q4S1NOSjNKL3BBVFd0NzJH?=
 =?utf-8?B?em5mL2FtUHQ4MDhIY0pLNGRIcGt5cUdMZkwxNE9jTzNKQS82VEZTWFBGQlAv?=
 =?utf-8?B?WGVhVlRKekxNbmIvY0JBMnlpZUhHSklILzA1WG05cUJLVXBFQmlGMzhoUU84?=
 =?utf-8?B?NUU4R2xZa29VZWd2VXdOVGoxZDMrTllSNHZRUVhrNnhDRmRLSVFyVlpWQVlF?=
 =?utf-8?B?TTlCZDdQa0cwSi80MjhzVUF0UmsvTU50cTRsUllyYVlYYXNkMVRxeU9jeVRh?=
 =?utf-8?B?dGhWMklWb1BiWU4vV2ZZU3FtM3FUZ202d0VyMHN4UllDOVJRQzZJVkJiK2xj?=
 =?utf-8?B?NEVDSXVaS2drM1lHTm00elQvcFZub2JvLzUzMG5DVVNjb0xHaW5IMEgvOXhP?=
 =?utf-8?B?OFc3K3U1YkZ2Q1VLZCtyTzZOMWp0TFV2a2FGaXFYTWR5dXRkakVoWFIrYjlJ?=
 =?utf-8?B?V2E3OHZocHBWcThkdzBWN3ptMlZ4eVc1bGQ1WXF3djlaaUtaSWZLZGFhRm5F?=
 =?utf-8?B?bjNic1dCMVo0YjZZQ0dobW15U2RuT1FYbDRwajkyczhTZTRpOGxVMS9YaFNM?=
 =?utf-8?B?ekFPb2Ixa0NJSDlab3F5SVFzUTZHRkpYT3BCNks5eFh5Skx6TTI3RVJ0ZWlF?=
 =?utf-8?B?RFlFQTJoUEZBSkJTczJzOFRreFcvRFBjK0F3T3BwUmpQQmkxWFQzN2g0RGNG?=
 =?utf-8?B?TmFQTTNxZFlmajBUM3AwOHlqR0ZnSm5Db0NWeVNhenMrNUVkU0JEV0JZZzA1?=
 =?utf-8?B?RXprdzZGRlhEdkFqczF1MlBWak1yai9oT0dkOTVySDE4SW9UL21vd0FFZmFs?=
 =?utf-8?B?NXlZUllSMkJYS3k2Rmd0SjZyOFpXN1RIc0FBb05vYXF2NDU0TXlKT1lFeUpr?=
 =?utf-8?B?WDZiQXhMS1N0dG0zbk5RaXkzbFBwdlQ5MU5QQ3pRZG1OUFdpSlRqaVJ5bFU5?=
 =?utf-8?B?Rng3azNHbTFrOXU3cUF4Y2JWNGF1cDAxY3lFOEZIVFljVWlIeitpOWFGL2Zz?=
 =?utf-8?B?VlZ3VkhRdk43bWlSdnhYelMyWFM0a0VhOWMrS0pjZEJkQUpiOG1FdS9BYVI5?=
 =?utf-8?B?Z3BaS3VBNWR3Z2k5SS9mckZuR0VtckhNeWpoUHhyVVJ5d2lXTzNxdHZDd3BZ?=
 =?utf-8?B?eGQ5dVlGcEh3YlBiUzByNzdZUTF6TWNoTlRWekJFZUg5d3h3bmlvd1ZUZHhI?=
 =?utf-8?B?Um9mOFprbWdHdEZWaFFRbXZackFoZ2pGaTBGYnZsbTBtRUFTQ3NkdFJGTTNZ?=
 =?utf-8?B?RU9oeHJDTDh0by9jbFppUEd1aHQ5UTIzV1F2Wnp2WWxCMVVaWHkwVTFadnM3?=
 =?utf-8?B?ay9pU0tSNDJpNnczZ3VJVkJpUTRBbWtLZ1I5NitzVjVDeG9WN3B2cEo4OXAr?=
 =?utf-8?B?TTRMcUMrYnFCWDFUNCt4UEwzWWJaUjBzUkkzalZVU2tLSENUOUVSMHBTU0k1?=
 =?utf-8?B?ZTdyM2s0WFYyNzZaaG1rRGRreGFGbHhWVTRPamFmWU9IWC96eDBURGc3MDA4?=
 =?utf-8?B?WGJYVmh4S2FJdzB2Y0VhcHRaNFQ0SjFzWGhBWXBYZTVNV3FyUzIyVVFBUGov?=
 =?utf-8?B?eHVxS3JXRDBVQTJjZUVPOEpPRStxRVlPT29mTjBqcktXbGwyZU1SSTd4UWd2?=
 =?utf-8?B?M0djZkc2amgyU3MyMFRrMFFMUVQ3M3htNFNEamxody8zd3lJdS9VUVUwVjFX?=
 =?utf-8?B?cDE5NEV2R3NEeXdJRDhQc0ZoN0ZZRFRlMFdKUmNBRW56aTNMNjBZUThTWUVv?=
 =?utf-8?Q?eaKzWJFR08EhzehY=3D?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b85cbb7-62e0-48cb-4f6c-08df56dd99d7
X-MS-Exchange-CrossTenant-AuthSource: DB8PR10MB3178.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:49:47.9717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PkHme38rdzRwUinTeV6w20VDFgaJJfeZaMIs7xLBuUHUzJEvsF7ID9RSykLxEVMP6I1Spuw7mEUZ1JiKYuD6Vfxt8q+eYYYtPWQhNvttGgA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7973
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Thu, 10 Dec 2026 16:49:56 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25338



On 12/10/26 5:44 PM, Jan Kiszka wrote:
> On 26.11.26 11:29, Quirin Gylstorff wrote:
>> This series adds a dracut based initramfs next to the existing
>> initramfs-tools one. Debian forky switches the default initramfs
>> generator from initramfs-tools to dracut; this lets CIP Core images
>> move early and tests the dracut modules in advance. Trixie is the
>> minimum release. It is selected with kas/opt/dracut.yml or in the kas
>> menu and requires SWUpdate with the efibootguard-boot wic plugin.
>>
>> The initramfs is built from the embedded-dracut-modules package
>> (embedded-verity, -overlay, -crypt, -factory-reset, -watchdog,
>> -sbcerts), which replaces the corresponding initramfs-tools hooks. One
>> dracut-config-cip-<module> package per module writes the existing
>> BitBake configuration to /etc/dracut-embedded/.
>>
>> Supported with dracut: dm-verity root (with or without secure boot),
>> overlay, factory reset (systemd FactoryReset EFI variable), encryption
>> of data partitions (/var, /home) and, with kas/opt/encrypt-all.yml, of
>> the rootfs partitions, separate home, secure boot key enrollment
>> (embedded-sbcerts) and fTPM/StMM (TEE and fTPM drivers in the initrd,
>> tee-supplicant if it runs in userland).
>>
>> Note: the embedded-dracut-modules source is still fetched from
>> gitlab.com/cip-playground/embedded-dracut-modules (branch main). The
>> final location is pending a decision by the CIP TSC. This does not
>> block the series: once it is decided, a follow-up updates SRC_URI in
>> the recipe.
>>
>> Not part of this series, to be done as follow-ups:
>> - CI/LAVA coverage of the dracut paths beyond the secure boot boot
>>    test: verity corruption, SWUpdate update and rollback, factory reset,
>>    encrypt-all, a runtime watchdog check, and a /proc/cmdline check that
>>    the dracut initrd was booted. Also encrypt-all with initramfs-tools.
>>
>> Changes since v3:
>> - Rootfs encryption (kas/opt/encrypt-all.yml) is supported with dracut.
>>    The mountpoint / in CRYPT_PARTITIONS marks the A/B rootfs; the
>>    initramfs-tools crypt hook understands the marker too.
>> - Secure boot key enrollment (embedded-sbcerts) and fTPM/StMM are
>>    supported with dracut.
>> - New: VERITY_ON_CORRUPTION configures the reaction to dm-verity
>>    corruption (default restart, panic with dracut). All efibootguard
>>    wks files set panic=5, so a panic falls back to the other A/B slot.
>> - New: SYSTEMD_WATCHDOG_TIMEOUT for the systemd runtime watchdog;
>>    kas/opt/disable-watchdog.yml disables the watchdog completely.
>> - The dracut-config-cip packages that depend on the machine are named
>>    <recipe>-${MACHINE}.
>> - qemu-arm64 doubles the crypt setup timeout, as encrypting the rootfs
>>    with encrypt-all takes longer on the emulated CPU.
>> - Dropped "qemu-amd64: load watchdog drivers early via force drivers"
>>    and the Isar update it needed: CIP kernels build lpc_ich in, the
>>    change was only required for Debian kernels, which build it as a
>>    module.
>> - "Fix expand-on-first-boot with separate home" is merged.
>> - Review fixes, CI and documentation updates.
>>
>> Tested on qemu-amd64 and qemu-arm64 (trixie, 6.12, erofs, secure boot,
>> SWUpdate, separate home, factory reset, encrypted data partitions).
>> Rootfs encryption (kas/opt/encrypt-all.yml) was checked on the
>> qemu-amd64 initrd.
>>
>> Quirin Gylstorff (21):
>>    initramfs-crypt-hook: treat mountpoint / as rootfs marker for A/B
>>    kas: encrypt-all: mark the A/B rootfs with mountpoint /
>>    Add ROOTFS_CONTAINER_TYPE to wrap the read-only rootfs
>>    efibootguard-boot: derive root mode from ROOTFS_CONTAINER_TYPE
>>    efibootguard-boot: look up verity and uuid env by image name
>>    read-only-rootfs: check ROOTFS_CONTAINER_TYPE and secure boot settings
>>    read-only-rootfs: do not mount LABEL=var from fstab with dracut
>>    customizations: make systemd watchdog timeout configurable
>>    embedded-dracut-modules: add recipe
>>    dracut-config-cip-*: add build configuration packages
>>    factory-reset-helper-efi: use systemd FactoryReset variable with
>>      dracut
>>    efibootguard-boot: emit systemd verity cmdline for dracut
>>    efibootguard-boot: disable the dracut emergency shell
>>    cip-core-initramfs-dracut: add dracut initramfs
>>    read-only-rootfs: do not install home.mount with dracut and encryption
>>    ci: Add dracut build
>>    Kconfig: add option to generate initramfs with dracut
>>    doc: document dracut initramfs
>>    wic: reboot on kernel panic with efibootguard
>>    verity: make the reaction to corruption configurable
>>    qemu-arm64: double the crypt setup timeout
>>
>>   .gitlab-ci.yml                                |  69 +++++++-
>>   Kconfig                                       |  41 ++++-
>>   classes-recipe/read-only-rootfs.bbclass       |  72 +++++++-
>>   classes-recipe/swupdate.bbclass               |   2 +-
>>   classes-recipe/verity.bbclass                 |   8 +-
>>   conf/distro/cip-core-common.inc               |  45 ++++-
>>   conf/machine/qemu-amd64.conf                  |   3 +-
>>   conf/machine/qemu-arm64.conf                  |   6 +
>>   doc/README.dracut.md                          | 162 ++++++++++++++++++
>>   doc/README.factory-reset.md                   |  59 +++++++
>>   doc/README.secureboot.md                      |  39 ++++-
>>   doc/README.swupdate.md                        |   2 +-
>>   doc/README.tpm2.encryption.md                 |  19 +-
>>   kas/opt/disable-watchdog.yml                  |   1 +
>>   kas/opt/dracut.yml                            |  20 +++
>>   kas/opt/ebg-secure-boot-snakeoil.yml          |   2 -
>>   kas/opt/encrypt-all.yml                       |  10 +-
>>   kas/opt/verity.yml                            |  18 ++
>>   recipes-core/customizations/common.inc        |   6 +-
>>   .../customizations/files/99-watchdog.conf     |   6 -
>>   .../files/99-watchdog.conf.tmpl               |   8 +
>>   recipes-core/images/swupdate-efibootguard.inc |   3 +-
>>   recipes-core/images/swupdate.inc              |   2 +-
>>   .../cip-core-initramfs-dracut.bb              |  54 ++++++
>>   .../cip-core-initramfs/cip-core-initramfs.bb  |   5 +-
>>   .../dracut-config-cip-crypt_0.1.bb            |  97 +++++++++++
>>   .../files/embedded-crypt.conf.tmpl            |  16 ++
>>   .../dracut-config-cip-crypt/files/postinst    |  18 ++
>>   .../dracut-config-cip-factory-reset_0.1.bb    |  43 +++++
>>   .../files/embedded-factory-reset.conf.tmpl    |  11 ++
>>   .../dracut-config-cip-overlay_0.1.bb          |  48 ++++++
>>   .../files/embedded-overlay.conf.tmpl          |  12 ++
>>   .../dracut-config-cip-verity_0.1.bb           |  46 +++++
>>   .../files/embedded-verity.conf.tmpl           |  10 ++
>>   .../dracut-config-cip-watchdog_0.1.bb         |  36 ++++
>>   .../files/embedded-watchdog.conf.tmpl         |   9 +
>>   .../dracut-tee-supplicant_0.1.bb              |  28 +++
>>   .../dracut-tee-supplicant/files/install.sh    |  12 ++
>>   .../files/installkernel.sh                    |  10 ++
>>   .../files/tee-supplicant.service              |  26 +++
>>   .../embedded-dracut-modules_0.1.bb            |  24 +++
>>   .../files/local-bottom-complete               |   7 +-
>>   .../files/local-top-complete                  |  21 ++-
>>   .../initramfs-verity-hook_0.3.bb              |   3 +-
>>   .../factory-reset-helper-efi_0.1.bb           |   3 +
>>   .../factory-reset-helper-file_0.1.bb          |   3 +
>>   .../wic/plugins/source/efibootguard-boot.py   | 129 +++++++++++---
>>   wic/bbb-efibootguard.wks.in                   |   4 +-
>>   wic/beaglev-fire-efibootguard.wks.in          |   4 +-
>>   wic/de0-nano-soc-efibootguard.wks.in          |   4 +-
>>   wic/ebg-signed-sysparts.inc                   |   4 +-
>>   wic/ebg-sysparts.inc                          |   4 +-
>>   wic/hihope-rzg2m-efibootguard.wks.in          |   4 +-
>>   wic/qemu-arm64-efibootguard-secureboot.wks.in |   2 +-
>>   wic/qemu-arm64-efibootguard.wks.in            |   4 +-
>>   wic/qemu-riscv64-efibootguard.wks.in          |   4 +-
>>   wic/rzt2h-evk-efibootguard.wks.in             |   4 +-
>>   ...i-am62px-sk-efibootguard-secureboot.wks.in |   4 +-
>>   wic/ti-am62px-sk-efibootguard.wks.in          |   4 +-
>>   wic/x86-uefi-efibootguard-secureboot.wks.in   |   2 +-
>>   wic/x86-uefi-efibootguard.wks.in              |   4 +-
>>   61 files changed, 1231 insertions(+), 95 deletions(-)
>>   create mode 100644 doc/README.dracut.md
>>   create mode 100644 kas/opt/dracut.yml
>>   create mode 100644 kas/opt/verity.yml
>>   delete mode 100644 recipes-core/customizations/files/99-watchdog.conf
>>   create mode 100644 recipes-core/customizations/files/99-watchdog.conf.tmpl
>>   create mode 100644 recipes-initramfs/cip-core-initramfs-dracut/cip-core-initramfs-dracut.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-crypt/dracut-config-cip-crypt_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-crypt/files/embedded-crypt.conf.tmpl
>>   create mode 100644 recipes-initramfs/dracut-config-cip-crypt/files/postinst
>>   create mode 100644 recipes-initramfs/dracut-config-cip-factory-reset/dracut-config-cip-factory-reset_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-factory-reset/files/embedded-factory-reset.conf.tmpl
>>   create mode 100644 recipes-initramfs/dracut-config-cip-overlay/dracut-config-cip-overlay_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-overlay/files/embedded-overlay.conf.tmpl
>>   create mode 100644 recipes-initramfs/dracut-config-cip-verity/dracut-config-cip-verity_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-verity/files/embedded-verity.conf.tmpl
>>   create mode 100644 recipes-initramfs/dracut-config-cip-watchdog/dracut-config-cip-watchdog_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-config-cip-watchdog/files/embedded-watchdog.conf.tmpl
>>   create mode 100644 recipes-initramfs/dracut-tee-supplicant/dracut-tee-supplicant_0.1.bb
>>   create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/install.sh
>>   create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/installkernel.sh
>>   create mode 100644 recipes-initramfs/dracut-tee-supplicant/files/tee-supplicant.service
>>   create mode 100644 recipes-initramfs/embedded-dracut-modules/embedded-dracut-modules_0.1.bb
>>
> 
> I'm afraid AI makes things too complex now: Please split up into at
> least two series, one doing refactorings of the existing infrastructure,
> also documenting those breakages of existing layer interfaces, and the
> second one adding dracut as new feature and alternative implementation.

Ok will do - i will do that after we finished the testing rebuild 
series. juggeling 3 series on the list takes to much time.

so the order will be from my point of

- 1. zstd and testing
- 2. dracut
- 3. hardening as lf legal is still one it.

Quirin
> 
> Jan
> 

