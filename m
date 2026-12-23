Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.57])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15168.1798047110363447199
 for <cip-dev@lists.cip-project.org>;
 Wed, 23 Dec 2026 09:31:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=b3ESHHVF;
 spf=pass (domain: siemens.com, ip: 52.101.66.57, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WLqidFDS1hrKqfOoKfeSjOoAxAwzYYQ7vdG7m9rN40BlYE548WuyiVT1k7QGy+SvTaDSej/SMKbnOj4Oea2afi0DJcRpA58JhAOEsm8Lvuk/9BPD3eFr1LAk3T6N9ffaIJEwsNgj7mUJvLX3HAZAwQjuVHg4fNz9z31c7mHToOZx+zgG9KJFR8YNcTggcaZEDQssJ/Np+j5nCMbXbQXAQbEn14hD/IGIKH+9/YVWhtKQMUactcRIqN4374Bu0lcXZLY6YG3ayyk9RgsOGpbipUbNyfiTA4fDKbCwqv1KXQhtJztYg4Ru/YnpniUeqSW0fk4RqYa1qtqSn5ah95470Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=viv3VfQTbewbtthVCQMxKylmGgX1+PDIrwmce3EtkbI=;
 b=MDw+iCY+gg947Jwtd/y7LMm277VWM9RqUnz9g4O4kWUbzXdpYn9RKgwdG2pmHefM33WRaMOslmmFFYqIBjV862Q7gCghAtHc6zI8nwv7brSClMNzn8qwhACMjXlaYT0M/ijz1Ruosn2pAobsWoC6E6KUCcy2VhMCR7TNzAjqhdVTIXdYcf7VOzHl2/WsX94UPks6dkTNg5/2F5BVbSlc/mK6egbsTPALyV6TgnofUvAPr/nxlLdxw8eZne/mwUzf8ctuV6agsH8/EOlYP9Ipc3gMYqJyelWc/IqecmlGlShdcHjggkDvhxa0Lw4Llb+KlyL2IySaCNZQO2WEdx9QTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=viv3VfQTbewbtthVCQMxKylmGgX1+PDIrwmce3EtkbI=;
 b=b3ESHHVF12Bimbniddh4lVobMYv/YDx7jPBpMFZl9BBkIKULOy3XiND14V74yQQZKkuiXbF++Vf0o5tsh6fgb8H0wmFixp3r+3Wz/RyBl5FilJaHajxRwYewwRwimVEh58OPontWeD4ZDwHHgxSZqq0rkz3yN36osmPhg0C3e9/d3Mzm4CDJjJdzZriKlmVVtvl+Xb+yG4HyWtp1f0wOTDGfKozFiWFLTGs1vIQ0rE0Iq2AjB1IWzxOiQdIn+VDoh9qRuodQH57gnGyeHptIHpYfqBrIkZ4QSqaXofXw5hdZ/25gCqFJQ4PE5QnwDS2eROE8bVV7kzJvz0V+/pbW4A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by DU0PR10MB6275.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Wed, 23 Dec 2026 17:31:46 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 17:31:46 +0000
Message-ID: <76cdcac3-9b22-498e-82fb-dd4dd7fc30cf@siemens.com>
Date: Wed, 23 Dec 2026 18:31:45 +0100
User-Agent: Mozilla Thunderbird
From: Jan Kiszka <jan.kiszka@siemens.com>
Subject: [ANNOUNCE] isar-cip-core v1.14
To: cip-dev <cip-dev@lists.cip-project.org>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BE1P281CA0156.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:67::9) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|DU0PR10MB6275:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d194528-7fad-4518-aafe-0ff03fc658b5
request-id: 65991bad-cf03-4c03-a441-08df611a9e4f
X-MS-Office365-Filtering-Correlation-Id: 65991bad-cf03-4c03-a441-08df611a9e4f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|55112099003|18002099003|261026140227099003|261021123027099003|261021121427099003|261026130827099003|261021133027099003|261026135527099003|261102123227099003|261021135927099003|261026121527099003|261009223027099003|261022075727099003|261021130227099003|261022105027099003|261022115727099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: uv0TkZOTkpD+OgBGPmwjxiuqj7JKBxPA4qOsvqmPvg24XqMptmmIlaTXMb5uGrWYYmxv6Tod2Qx6Nj/7+3z4SBDASBVBEqjdk+li9nMHsQ7SxEdnNzyELaAe5qb1SyxivmARLN8XrQKjqiNFWd0C0iCs0rbFm1v+4AM5l+DbJJ79hK6lGQBlTFxbW53p8TTA2yEeX4ecIuXdw2NyiKkxDLibxaFEjwIxuqoEe0tj8GXd8S47F6qdJT47Ecv2mbJZmTfMNK81YYoHrr6YolSUmA7zJrazyd84G3wMfwEP6Pt1FR59FScBeeoF1beVq8oNKhVaRZRajJTN7Pp/Ne/e64Nhu8UHMfx8TYZFWQct/Ed5OFdvZwV8oaiC3O6tw7ceQCV8dIEII+I98Wa13OiqzlzcV19adrL1/gSagpjdJSPeqHHZ2XSNgS5nPLwz+mSYQOHOpO9TaOboCJt1pY6xKVcQ4fOdPjflAFnPmAJmFli8pCtWJMiP6X3TVpMZ1FiG/WDiO5E4df1cKCM+gMuI8YV8no84QoBHxL7WpvoL7140S75McuD4w5qGsxtqT+Vcj7WG9n4vryhEMH8zi4rdX6HXLmnE57DFK/8IJcwPckwulccBHu8D3ZQwG142TqAY
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(55112099003)(18002099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026130827099003)(261021133027099003)(261026135527099003)(261102123227099003)(261021135927099003)(261026121527099003)(261009223027099003)(261022075727099003)(261021130227099003)(261022105027099003)(261022115727099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3JhMWF0aUdVM3RvdG9jRDdvdVVuemdxeW1Ecjh6Rm9nWWFMNHpjNzRKRzkx?=
 =?utf-8?B?TTZqWHBLdVVXd1cxVG9oZTRpamgwQWx3NG4zV3NoaW5LYU9heENETGkwWGZs?=
 =?utf-8?B?VkQyeUxMU3hVUHJMRzFRbWRoVEE3NVBCQm1hL0ltdXhuZDF1ejd3dmFOTnAv?=
 =?utf-8?B?ZlFhamhMWVgxNVBMVzV3cEdRUE8wc05pbkdDanBETXJpWWhiVm9xbTJCdkNZ?=
 =?utf-8?B?NTh2akl4WFhTOWg4VDdnWVBXQUtVYXBCTFZvRkdiRmQwQ01hR0FKOHNKVWJp?=
 =?utf-8?B?THhkZFFsVDVnR3Y4dE9tWDBqYmp2SWg4ZXBJRmZUNXRiRVNQaVJHdVZpTFI4?=
 =?utf-8?B?ZDdHZEhDV1FuZHFTUlNFV2hGTng1N3R4bWRVaWNXVVBQM2Z3U296Qnp1SGhi?=
 =?utf-8?B?dlJIYTJ4Q2o2bE1Eb1Z4bDRjVGJGWnR4bU16TFAveSt6SldRV2Q0ZjVZOFd5?=
 =?utf-8?B?a1VPbWEydEVUOXRrRmtCTFVWaHdFQlRldURjOFdJN2MwNkhjdjZjVWNTUmZy?=
 =?utf-8?B?cEdQUVRkUUxmalM3YWVOQ21qdU9wcWtaVXU3THdLa2ZsM28zM2x1WUU4T0ZK?=
 =?utf-8?B?WFVZaXIzWXdmY256U3NWM3VJNjJueEdjditQemsvMng4Y1hBSjk4R0lZQm5w?=
 =?utf-8?B?d05pSGZ2TEIrbVdmREpWMmhXUktZbzA4TXpMMnI0MTY3M3BrYXZTV0RxVnZz?=
 =?utf-8?B?eG1YY0hCTXArMGFTa090aVV4R0VVY1ZEL0tPRWNTN0x2aTVQNXFUWVgrOGNX?=
 =?utf-8?B?VTZiTGlzSjZDWEVuN0cyZ1MyS3VuTnMvTlM2bGF5Q2pydW9Ya1Z3SXdOZHlM?=
 =?utf-8?B?MkJxM010eWtIWFYrN040SGtDTFhYSGZWbEpSdCtucGJTS2pMcTNXbzVnMjJS?=
 =?utf-8?B?UkgyaVRVaU9uZ3FaTVJoSVhkSEROSXVOYVhLT21MVWpYMzQxUHZaTnpmdFU5?=
 =?utf-8?B?OHFNVnNGa01uT2EzZENKdzh4ODFuMFIxOXRPMEswOWNRTVYwc3hodFZ5K255?=
 =?utf-8?B?TTlPRm9RaVVORWdRTmUzaTdoZVNmbzk1dzhFMFh6bWxsNUExZmlMLzFQVk5n?=
 =?utf-8?B?aDFEM2ZYNWxWbGdiSTg5STlZSWRhYkc2UERoWjRHaU9MQkw3YWwwM2V6SURo?=
 =?utf-8?B?T2xBdXcwbFFrRGhHWlRTcjJhSW1yRThoU3pDZjgzaTF2cjc1RkVhREY5NTVO?=
 =?utf-8?B?eGlGQlN1bGJ3dG9rekhDR2x5UzgrMzluRFIyYmhNbDZyNVJIbUcvRjJkcnd4?=
 =?utf-8?B?dFB0c0pGc1JZS3U1UUJHRlpFbkdWdzhEbTBnNzB3d3YrRXJJRHMrbzRMQU1u?=
 =?utf-8?B?ZUthN1I1OGJjOWZJNDFHb0FNVTZ0MlZtcDNPckVZUDB6clY0NC9YSnpkK1lu?=
 =?utf-8?B?Y1lPMmxuU0JUK1k4aEJva3dRYzN1Y0U1UjRCNU1nSmJkN1U5dEQyb1pPUlpr?=
 =?utf-8?B?VVpDLzNUZklNTHZNS0lLTmc0ZE5MZFI2ckF6VmlJYlJpVFJQMmlWd0hwVWdq?=
 =?utf-8?B?eXlnem5SeVZvdmtydjJCQTkrZ092cE5qaHFqdCs0dnlSeEhycVdLZ1JURE9H?=
 =?utf-8?B?VFlCSDliTlEzQlI3YkRnZ2dVNVRhdnVIajhLRXZ1NlRldEtaMTRycHhibURP?=
 =?utf-8?B?Q1V5SXpQeVpnaXpoSldIYWZtbzkvRU4vbUNseXpoY3MyR09zQkFrZ3dnak44?=
 =?utf-8?B?STdnWk9uMWFZdTc4dmlLenU4bTZFaWFGM3BwamFtcGpwdHVzbEE5azJyc1Y2?=
 =?utf-8?B?RTNpRm85R25VMUhrajRkVUloUXRxRXM1emI2TlJNWFJpdkVwVFN1TE9wQkx2?=
 =?utf-8?B?YXpsenYvaWlhMjR6TndhcE0zd1hFNEpCdmswWVJUVm1Eb2NRaEdvMVpZM2V3?=
 =?utf-8?B?WTVHamdWZVVSM2xvMU9UUjVaZVNSb05NbkYwSlVWa1l0VFZvNi9MM09xWktB?=
 =?utf-8?B?Q0NGTmd2MkhHUmZIUGw3dHdmTUVzbmMzdlp1STJlZVNPZWtsdUJIRVhURlhs?=
 =?utf-8?B?eW5wZll1a3pJZDA4TWlvQ093N0t2UnZkR0ZDNE1xM2c5cS9xbzlFUDhMWU9D?=
 =?utf-8?B?QWtVc0dzRFVET1VqcnE4YmdHOXM2TWZxM3NHZW9TMVB6SHNETFdhQWlxOTNN?=
 =?utf-8?B?MWI5Mlp1enBoNGQ3dTZiQUtUa3lLcDQwN3FRVVJEMWl1ZzhMaE9LdldYbjVz?=
 =?utf-8?B?WStCZ2RiQnRYWFJSVitlVzlDamVvRVFpbUtPMlFDK2ZYemtSU0VSYU8xNWRv?=
 =?utf-8?B?QkQ2SjBpQkdPeHhhellFbEtUbytvQkh5VTVrSU9zekh5K05qYSt5bHVmL3Bk?=
 =?utf-8?B?ZGs5NWdKZHJ1eHVFdDQzRTRnU2ZXQXAwOEFFQ2pOYjdXK2pHcWRxQT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65991bad-cf03-4c03-a441-08df611a9e4f
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:31:46.3966
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JyP84ahbziQqUdzuCeWFOGq3EZLXMv1j9oQ0lbSVqpqFwUj9Vh4et+1HZdjA1L5Y8NQMbVIXQVltkXz8vYFczA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6275
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Wed, 23 Dec 2026 17:31:51 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25489

Santa is coming early, and he brings a new isar-cip-core release with 39 
changesets, 11 contributors, 104 files changed, 494 insertions(+), 216 
deletions(-). It's a calmer release, fitting to this (hopefully) calmer 
season.

https://gitlab.com/cip-project/cip-core/isar-cip-core/-/commits/v1.14?ref_type=tags

The release contains a lot of smaller changes, nothing particularly 
outstanding. We now support out-of-build signing of SWUs, accelerated 
the wiping speed on factory reset, improved compatibility with upcoming 
forky (still more work to do), and improved CI and testing in several 
details.

Check out the git history for further details.

Thanks a lot to all the contributors.
Merry Christmas and all the best for 2027!

Jan


Alexander Heinisch (6):
      swupdate: Split signing and verification configuration
      docs: Removed obsolete IMAGE_INSTALL from README.swupdate.md
      README.signing: Fixing typos.
      sign-swu-cms: Refactor signing script to be reusable for out of build signing.
      swupdate: Add out of tree signing script for swu files.
      README.signing: Added section on out-of-tree signing for updates.

Badrikesh Prusty (6):
      linux-cip: Update to 5.10.271-cip78, 6.1.189-cip61[-rt32], 6.12.112-cip33
      linux-cip: Update to 6.12.114-cip34
      linux-cip: Update to 4.19.325-cip137[-rt51], 5.10.272-cip79[-rt35], 6.1.190-cip62, 6.12.117-cip35
      swupdate-config: Switch default digest-provider to opensslCMS
      linux-cip: Update to 5.10.275-cip80, 6.1.193-cip63[-rt33], 6.12.120-cip37
      initramfs-factory-reset: use 1M block size for wipe and show progress

Benedikt Niedermayr (1):
      start-qemu: allow more variable injections

Clara Kowalsky (1):
      Add missing whitespace around assignment operators

Felix Moessbauer (3):
      efibootguard: disable testing instead of removing it
      efibootguard: only patch control file on buster
      efibootguard: drop dead code originally needed for multiarch

Gourav Singh (2):
      security-customizations: Use ChannelTimeout for remote session termination
      linux-cip: Update to 5.10.276-cip81, 6.12.122-cip38

Jan Kiszka (6):
      Enable watchdog on de0-nano-soc
      start-qemu: Fix execution of test image
      u-boot: Use release artifacts instead of generated archives
      linux-cip: Update to 4.4.302-cip116 and 6.12.118-cip36
      scripts/update-linux-cip: Improve version sorting
      Kconfig: Exclude security image from buster and bullseye builds

Nobuhiro Iwamatsu (3):
      u-boot: Change the mirror URL to u-boot-project.org
      Kconfig: Sort supported boards by architecture
      wic: de0-nano-soc: Fix serial console device name to ttyS0

Quirin Gylstorff (7):
      fix forky tests adduser is not installed automatically
      Fix expand-on-first-boot with separate home
      tests/templates: install packages non-interactively
      scripts/deploy-cip-core: fail on missing artifacts
      ci: deploy zstd compressed wic images
      ci: make the lavacli image configurable
      tests/templates: do not fail the test for an expected swupdate failure

Shivanand Kunijadar (3):
      README.tpm2.encryption.md: Add additional information for SWUpdate case
      factory-reset: Avoid unconditional stop_watchdog() invocation
      ssh-pam-remote.conf: Remove deprecated ChallengeResponseAuthentication option

Srinuvasan A (1):
      Bump kas header version to 23
