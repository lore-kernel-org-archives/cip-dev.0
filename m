Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.17])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75176.1797255340260822048
 for <cip-dev@lists.cip-project.org>;
 Mon, 14 Dec 2026 05:35:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=u/jw0lnX;
 spf=pass (domain: siemens.com, ip: 52.101.65.17, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qOcweeQoHclqJ4xXOwd00bJMB+KpaUmcZvKU5kWcQwGi1sccfF2j5jX/KDvMo/J4+LrYtmBhWHLWD2cnhLDOfU9PoFpiacgzU5PZNJzKVPQOaDbFnp7DZ150ozADBtiGX9/tCS5jVh6oqrWF7QfxqpGzzATtDDmLj0WtrtleuLh699GoN8W9O8tfIuPtQnDwMmt/rXbDSl+mc4xG0WbV2lhG64DPsjWn30ptjzoZ/MroSmqslfcexlIZsjN9EYVQTkpQcQS+yQ2f6m9tM03X7X7x9InKsO3bUZADlmEbiyViSXpkmiGkcMQ83+cgCCht6u1wqCr7HC+gCg9ZxAwPzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f2QQK2bYtyPL8POHDs9suz+YP4MfHAH49NTQs9QC8po=;
 b=UDn2y62g2TEXRaZ8OSgMObtnjCpQaf2rbV9pAYRq60/QgABBh+3FQaEBLlog5K5M+6K3bldNwm2FDvxqE7O44F/RrLGrot8ROby1N5WsnuQaXu8g1RicDhWRsYuqwiRaB9PUgmtOKbJSmk61GNQvM8Z9gedY5+062GHoSnOGRIgmNHGzkxa6+qqfPWAGoh6GZWzaQCBwR6JJSDZvl5itl/C+7Ktpph5+hRN53lB/7I6jlWikWTkbnqJvX9C2e2+gofsQ1ga5W+/8WZ0htFh+em7/O5KA+hHrAo4/TdHRPYEQfZ6AZ1Pju8RXzf7RGjf30Y4y4pkTaDl8PYxmSuBoOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f2QQK2bYtyPL8POHDs9suz+YP4MfHAH49NTQs9QC8po=;
 b=u/jw0lnXIzAwfZFjUX2/G4b0KUXYt+yLBFrXng5qk0kNks6HinrvnEfaBtnQ8BBx2aWjFLmWq9k9+LkPM4wpI8fIc++ZghYaTQJVkreCQnmBo/T6BQMhVntthtxLNy2AjMepTx9ZfaHKa0GYnPzfnorLecWNCXvggfvwLCxoBkmiTv5vdOwYp+C6zHIp6051KyQ5DqFivE55LXdaLxzw7eWBYLJ2CclzPV8rO+KH38phhYmzhOvui8Qa3h7DOiYRoiyG0h455sVrCk7jRKdERR6ltYa9xhoT4DLTUtaNC8fsffEFjvKQcAP6Nuqzz9f34hQKhQf7amirxsgbvCVJ3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA1PR10MB9459.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:35:36 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:35:36 +0000
Message-ID: <e5e29516-7d11-4596-b0b7-28d00a301313@siemens.com>
Date: Mon, 14 Dec 2026 14:35:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [isar-cip-core][PATCH] initramfs-factory-reset: use 1M block size
 for wipe and show progress
To: Badrikesh Prusty <badrikesh.prusty@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: quirin.gylstorff@siemens.com
References: <20261214100829.624620-1-badrikesh.prusty@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <20261214100829.624620-1-badrikesh.prusty@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::14) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA1PR10MB9459:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8cd1620e-2347-4b37-bf8b-eca9d516a4ee
request-id: b31ac213-2dec-460e-4e81-08df59e72270
X-MS-Office365-Filtering-Correlation-Id: b31ac213-2dec-460e-4e81-08df59e72270
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|55112099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: WdSUC8CxGCjn2WShiocT952zrbJmRbcQRWr5uf+15CuhzA9ih/kRlJRsA4uIquExe7XzZS+1KPt+ej7Ciz/m/l9rX6LRuedPixfuOKuQmVt2WW97rNWiNfn5Q2i8v4FMoy/YPCmS853plDQKp1y/9l8q5O+VYqYHPvdxXGTdHzdN31QLh7WqgmcYW4N1CRkGQXPgpTJA1m1VD9489ppohsYwnwJG1frlUa8F4BjWyAwHJ3kxv3JwehKyDdzWl49kVP1smylhc+rTx1CaOTYk6HjrdNnklLQypnTaLhOqz6i8NRbhhvVf0MWWS+zS6CnzDM2SyccRXaLD1u/7xgOGOwJ9nc//aMJOeVRnhlVr9q3AqNYOskcVWo0fQTvdrJ7ATsCur1lbLI32reN5F5/S5nDgwxOmFb5GLM974Jt8Z5WN46ezsDeMtJ9dV46piC4rt4GWPvmgtnrP9NmiKIb2HeSdmB+n8pKFbOV1xRrfBqdwfMoypdaVzydlCBlnC7ZuHNExnC14i2CqPlAeWQyIlNLYN4k+p7t653xS/nUDHPCQGqrmXT5GGOVwi1KkgoWHmvM78dRQmg2roGpgx69+2EilERlEunEjmRW5l5yay+oNuuxzN6CGY0czzvqDSRHjdND1kMJ+I1WtUwX4HZUTolwkFSxtxxHygfeuix8/Vc8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(55112099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFd3WlhCbDFqQytBeXAzRW9HamwrWEdwYjV2V2UzVkZiWS9EWmNxa2VMdXVw?=
 =?utf-8?B?dHV3L1FhWGtubWxEWmllMW1wQ2JiWlNhWHJzOEdFeTIra0U1SWRHZ2Noc096?=
 =?utf-8?B?bE4zbFRvZkpwcThxQjl2bDVmY1BHSnhHdms4R2Q5M0RTZzlqWmJNMGh2d201?=
 =?utf-8?B?aEd2ZGcrWisySE0wSFpveW5rMWZRN0VyMjYyMWh1ei9wajJlUHdLeHh2MG1T?=
 =?utf-8?B?eTQ3eWYwSjZXQTdqUzRzUWhIVE8xeXJadHhUWG14SkhyTjdSQU5rb3RGSlVS?=
 =?utf-8?B?aXNZcFNvY3dwOU5LVEMxMlRLVURDRkE3VkUyUEF3by8rTFRKSExUYXA1Y2VU?=
 =?utf-8?B?SEdvMXFaZWZmTVZHcTU0bEZCbGN4WWFJU0UwakJpVGI4TGhOY1hESkZNUVJj?=
 =?utf-8?B?SUgzallQYmhyR0NHVi9ORDZ1dEp3VWNrNFp5Ync4ZnFwM0FKVjFmNmRGRDRy?=
 =?utf-8?B?ZE5qa3F3UVlGaHcxYWVqYVkrUGJCOEJoVTZzMHBnMmNoSkZNdUltSFN6Wmt6?=
 =?utf-8?B?VG1xUEwvOFQ2YkE3eS9OU0h1bUtweC9jOW5YNk5xb1YxeUorTFZwMk1SbGdn?=
 =?utf-8?B?S1R6RExyZWlsNG1vWjJFMW1NaGN3UVB4aXAvL1hPUEM4d1plWmFzNVJxcUl6?=
 =?utf-8?B?bllwNFBvb1U1eTJmd1ZoWWtxTUUrM05SaElTZkl0VndTbFdYQUtQNHhjNG1K?=
 =?utf-8?B?dGtXYWtaNTliODFHTWUwS0Q1ZWNMUFBZVU1KeHZxZVl4MENXSFdSMWEydUwz?=
 =?utf-8?B?K0g0QkFidTdwK2FiOXBmeGFIbW1rb0NBd045dkhNN2w4TEZ1cURaekMwYjd3?=
 =?utf-8?B?SG42Y05VcURwNXF6Y2Q1VGNXeFl6Qy9sbVhpRTVNQlhHL290b04xbUh3Yy9O?=
 =?utf-8?B?alI1dm5KakxpK0JzRkRsaFl6S2xoNitxU0lXKzZpUXVCRk8zdmFJT25ReDE4?=
 =?utf-8?B?VTBzTVpWWGpEYmpZWGFLUHU2MU5OcS9FQVpnd1ZlSk5OREtGNWcya2xzeE9i?=
 =?utf-8?B?SnJ3Zm1rakpiMzk0U1RraWlPdmFyWitGcDRVSkhGaVhITUFSYzJOVklTc2ZC?=
 =?utf-8?B?Zmc5NkN5aXJrR0dlUytxdGRUNkVNUFplQVZuRU15aVNFTzlyTVRkYWpBNUk0?=
 =?utf-8?B?MnBFeG40a3lDMWRoRWNlMUpidlc2TlkzTDZDclJWV3pFaVBjSGoxSTNRVkVN?=
 =?utf-8?B?MlRLWFgxbUl1OC8reWdiWTVtQTl6QUNtdHNYblQ2MDVyRTdCZkpqc2c0bGds?=
 =?utf-8?B?UWJneG9WOXpEL1BFa21mSjZDNWlMb1VpeDVMYXFTYVlreC9vKzdGa2RFblhj?=
 =?utf-8?B?TjBVNUxzVVJ0RUdmZ3phZ0luNFp3OFpHcmNjd3FzUWNFVGt5YklHUkRZaUVj?=
 =?utf-8?B?VjRYeVM1R0lBZWtMZEVUclZlT2xLc3VkQW9FSVBjQUl2RVF6b1dDQWJERE5z?=
 =?utf-8?B?cnNXYXBWNFRnZUhKZ3k2T0pmaGNYdUpCYWV3Y3hJK0ZhNjJabkRnVzh6L0VE?=
 =?utf-8?B?QUJXMEZxVXQwOU9lZEhEK0NOYWpqRVVtMkdUcTEvZ2UwL0xvUEJHSUQ3czEy?=
 =?utf-8?B?K011WU5WbmRmcnlDNnA3Zkp5SmV3aWQvak9jUEc1eEpFcEkyZWZhK3Y4K2NI?=
 =?utf-8?B?Sk8wUXJJVStYc3JsbHhPL3Z5T1ZUTzBLeGlXMGF5blFYN2ZBQ0VzTXcrc3ps?=
 =?utf-8?B?WlpqVStJMFp4T3pCci9MQjhmSHArOWt2Q3pHMUtkMDd5QmpONVF3Z0Izb1JX?=
 =?utf-8?B?N2g2OFRjMXRuUUFrZ1pibnpEVmI1bi85ZDNuZU1jV2N4enIvYkR6dUQ1WTRs?=
 =?utf-8?B?bk9JbERpcEtvYWhrMEFhZWpnWkFHd2liMmp2S1NRMXRqY21PYkRIWkl3ay9G?=
 =?utf-8?B?UldpNkFkbElJdEIyLzFMVjlENVlFQWFTYTNLTU50M3NJOHg5T1dsN2d2aFNQ?=
 =?utf-8?B?L1U5WUhNYmxpbU50SFpHWXBMYUpNQWlveW9EOUlrMFZYeEFEWWsyeGVBQVFZ?=
 =?utf-8?B?SW1yZ1ladkNMQldYb21sOWh5aUNYdTB2OWE0SjJsZUpFWHYzMUZ2QWJ1dXRL?=
 =?utf-8?B?RllLdDdsMnhaTklYUU82VFExU0hNampUNCtXQVRFbE1rU2dyUUZER2lpdHFh?=
 =?utf-8?B?VnZJQlVNZzRuSmhSdkdYdWRYSGM4cFpuMDNtVjVWLzFWWE5vNEkzRnRpOW9J?=
 =?utf-8?B?R3BnSXdjVnpqTjNYUUxCNW1MT1hMS1liZ3VnMjZIZzNEemRoTUVoamJKbk14?=
 =?utf-8?B?UEYwOXF6TjN5RG52Q05ZMktMNndEZmJhYklxUWNPeVQ5SzVDVzZwbzh3Y2tw?=
 =?utf-8?B?aU0rbU5XM2pWa2hQQXNJdHdhQWNoaThDUWpXNldCREM2V1pKR1FUUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b31ac213-2dec-460e-4e81-08df59e72270
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:35:36.0964
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +AmlxI9PvxxjfOplQSZJ0pHR7WBg3z/6CxDWvfxPZTVG9n6qmqJvOQM1YYG/4uLYmwdQaBr7bkfNpeA7Eoaa0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9459
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Mon, 14 Dec 2026 13:35:46 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25375

On 14.12.26 11:08, Badrikesh Prusty wrote:
> Commit 810ffbe5 ("initramfs-factory-reset: Wipe partition before
> creating a new fs") introduced partition wiping prior to creating a new
> filesystem during factory reset. However, it used a block size of 512
> bytes (bs=512) directly matching the blockdev --getsz sector count and
> provided no progress output during the operation.
> 
> Writing in 512-byte blocks with conv=fsync causes massive write
> amplification on flash memory and millions of syscalls. On targets like
> the AM62x EVM with 16 GB eMMC, zeroing takes ~15 minutes with zero
> console feedback, making the board appear frozen. On larger media (such
> as SSDs with hundreds of gigabytes), a 512-byte wipe can take hours.
> 
> Switch to bs=1M for dd by converting the sector count to 1 MiB units
> (device_size / 2048) and add status=progress for real-time console
> feedback. This preserves 100% physical data sanitization while reducing
> wipe duration by ~80% (tested down from 15 min to 3 min on AM62x EVM)
> and ensures users have visibility on long wipes on large storage.
> 
> Signed-off-by: Badrikesh Prusty <badrikesh.prusty@siemens.com>
> ---
>  .../files/factory-reset-script.tmpl                          | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> index e9c76d9..93c3593 100644
> --- a/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> +++ b/recipes-initramfs/initramfs-factory-reset-hook/files/factory-reset-script.tmpl
> @@ -73,8 +73,9 @@ if /usr/sbin/get-factory-reset.sh --delete | grep -q "factory-reset"; then
>          if [ "${wipedisk}" = "true" ]; then
>              log_begin_msg "Clear device $target_device"
>              device_size=$(blockdev --getsz "${target_device}")
> -            if ! dd if=/dev/zero of="${target_device}" bs=512 \
> -                    count="${device_size}" conv=fsync; then
> +            count_1m=$(( device_size / 2048 ))

What if there are trailing sectors, and the device size if not
1M-aligned? I guess we need a 512-block run for those afterwards, just
to be sure.

Jan

> +            if ! dd if=/dev/zero of="${target_device}" bs=1M \
> +                    count="${count_1m}" status=progress conv=fsync; then
>                  log_warning_msg "Could not clear partition $target_device"
>              fi
>              log_end_msg "Finished clearing device $target_device"


-- 
Siemens AG, Foundational Technologies
Linux Expert Center
