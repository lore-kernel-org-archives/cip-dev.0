Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6687.1796972277914467899
 for <cip-dev@lists.cip-project.org>;
 Thu, 10 Dec 2026 22:57:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@siemens.com header.s=selector2 header.b=w6PTw8zt;
 spf=pass (domain: siemens.com, ip: 52.101.72.50, mailfrom: jan.kiszka@siemens.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K9f7bXHJkxbdZLUEzDkuyOWK1tT/R/z5NXa3VDiVX2+832bBIvSxIG5BBoMMwg230PMwspdJ/rreCqxitnrE0qf5JkYsDbFSdYIKp6RGJ5RNaNoWnp0C7bvob2g/wnCT2NRkGjT/0RgjuR56lStL7yOdpj3Vf0J+QHdzWimLax9sF0M8pnt0+Wd3ExniudSrYXfYFsU8Rjb6J+T4K0snKfLCNB09OOS7Z8XGx6eWwvz2fGurCANNVAgMlC0lOxagbbRn8IsZoIKKu3TTZVrjDCiv9tyWw9Z7ovfXJi2Vqkz47osmmmJifD+rPWzcMwjRk11u1uF7xvNSVqNvnw3qcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=odvLXY+Ap/jTpS3/wXtMsI78GdkGUWKFCT2sGVhpYfw=;
 b=DHCLhl36khJz7/ty55lgzwZPoxghlWGFQxmDpSDLF3KhMlVcepNjFlkVunB6Vi45vMfE8I7UDM31y+/BtfQzA6fCxXYn9HOf2GgLpJ1rOSOcWcvhiT+wekBxWHOYeqiYyoWhbFZtZQYSAZBl65plne/+MlmxtN6LcLwCzVUaWExunxLvltspWkTWf94yKiPqmtOnMVUeapOCMleuLPmwBRnN5ejYBSLQevp5z6OVMQFQr1D6UNSQS54YhYfmOIuyJg8cgGJQLXzSFfgI/4KgO0SysR914fi62Y/pGR5E0s0YRRHZjbfZif2gOVH/pBn3eZjjstcvaKgaWlIs0Krbvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=odvLXY+Ap/jTpS3/wXtMsI78GdkGUWKFCT2sGVhpYfw=;
 b=w6PTw8zt8xIR9+K6/dYn0crDJunDDtLhZFoAx4mggonTZ3vKaJgDy/1lCx4tl9nD+JnH0P69Y1RS8WtaRY7UvFEn2txqwkAoiDVGoU2B6GVhqiTQlFH0UiQapYrM3y3chzIksmGlmW5uKkIjfNS2n6msMuwRL2ribJuBkGOK7ApVKeyFkGELI8cesO1ZUYRPvkyKalHHT2QTXjXAFrgQKCRfweBoGa46hyBtUd8r3KhAdTtXIh5xAxCPE0uBPA5Lw1/MpmmX+JlYxVXqgyOPrNUp8iVV0xPkH/H1u7jQXIQLUiVcNjIQT+ee/gGIZjxV8dooWL06dCyrHj3sEjMTEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10) by PA2PR10MB8785.EURPRD10.PROD.OUTLOOK.COM with HTTP
 via P2P; Fri, 11 Dec 2026 06:57:54 +0000
Received: from AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e]) by AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::fbce:789a:27cf:d1e%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:57:54 +0000
Message-ID: <9b73ac34-5ca4-46f7-b39a-a0a310315c20@siemens.com>
Date: Fri, 11 Dec 2026 07:57:52 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [cip-dev][isar-cip-core][PATCH v2 03/10] ci: make the lavacli
 image tag configurable
To: Quirin Gylstorff <quirin.gylstorff@siemens.com>,
 cip-dev@lists.cip-project.org
Cc: chris.paterson2@renesas.com, nobuhiro.iwamatsu.x90@mail.toshiba
References: <20261201141553.379881-1-quirin.gylstorff@siemens.com>
 <20261201141553.379881-4-quirin.gylstorff@siemens.com>
 <036cc1e4-8885-4526-aa9d-b497b3675e49@siemens.com>
 <c72b8883-fde6-4f9e-9909-17c98870adea@siemens.com>
From: Jan Kiszka <jan.kiszka@siemens.com>
Content-Language: en-US
Autocrypt: addr=jan.kiszka@siemens.com; keydata=
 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
In-Reply-To: <c72b8883-fde6-4f9e-9909-17c98870adea@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0132.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::10) To AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:785::10)
Return-Path: jan.kiszka@siemens.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMCPR10MB992291:EE_|PA2PR10MB8785:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8f007fda-3f54-477d-b6c3-209088d5be26
request-id: fd0e404d-184a-40ff-6542-08df5754144e
X-MS-Office365-Filtering-Correlation-Id: fd0e404d-184a-40ff-6542-08df5754144e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|56012099006|4143699003|11063799006|6133799003|55112099003|18002099003|22082099003|261022115727099003|10067099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: +HE0YGR5zYOLQi5t+h7N2m3NQ+LewXHjfZzCCVg+nsoeK6frLs1WuDLxh6VgI1SAVPWMeQ+UOQgpAfEI+25LwW4y6wSDIXF48PcaFj0XTpfrXkcvLcZDFkwVnG/iXWGPME5GIGWtYrjDgc6GoEJtn8rYOLElUMQFTgRVFZ604GItONmIDXCivMzENFJrW5tY378UU6zVTB3aSAi7Ut1laL4HAfNAdgfr6/7d9C9Rw0fK9VOzB5d7VRXzwlkozp6e7TRX+UdroDbSZdeZcULDDcZJaVAcDyHwuBtI0aDC5B80/TbEi5kQfw42QIJ3N7z90t2r0EsgDJy69uRkzYAEFSvzanAM59b6oIxVlmX6D+eTOowoHqlqi7LuVoTzRNp+z31wo/I6/miKQ1bKcZ/eo/xAhNgP7T8mnj6TD5PB6G3klbA0epRRpvzCUFVjofdGRM1dc3/d86uMujm3TQJFT1QmL1Y72V35s4DaX3Xh3kx/K7boJkmTzMGWKi1z34VPJOAEOQHOjRjSMFQQ9SmjuKnJ6EBWMq+QnIhI+uCfytJkBwnAidmsm4jX1xMn33LtRW4qwNLubhEm85RJuWp1VrvieyNo0Ft5tdlB/aYNzq0amxVjqdEB9AJMNX9CmxGC1Mtr/ovPIdpmD08NOZfYGkdrmOl8IxdK5SOfE3lluAA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(6133799003)(55112099003)(18002099003)(22082099003)(261022115727099003)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1dobUI4blhuN0VrNktqa3dzeFUvNmNNUFRzRlEzSWRlN0d4NVpHNk9SYUNG?=
 =?utf-8?B?SGVhYVJaejRRNXdRVlY4aWE1VnY4MjNmOUdOWDJZVHJIbS95cUlhY3dJV09Q?=
 =?utf-8?B?bG1qRlFiL2VNYVE4ZThoL1FZRzF3UE1HSEllQUZ0STZUWlJvbnRQTkVPTGhD?=
 =?utf-8?B?TnZuNDhSVXh3NWxkQmJkaHd6cUs3UUZPT1pZZXl1ZWswNjROdGlYdklDS1oz?=
 =?utf-8?B?bndFZjhZa3Z1YmxrTmI2Y3lKMUhveFN0WTJHRDF2V3pHVkpmU1g5USs5Y1Z3?=
 =?utf-8?B?QmFRclZCUlBWMnVZWWFVUFAvWlRhZ1J5MlVKT3c5Ym04VkRTWnFKTGVXaXNv?=
 =?utf-8?B?ZUtncy9EbUF1UG5xdkdIVE1LOE5wbnhJdEVpT0Y1UDRidXo2RWlVRUlQQnVG?=
 =?utf-8?B?S3QyNE8vdVRpUm9mYjV6Q1lUNUZnbkNCcnZYUERBQTdQZDJDakNMUW1rL1VD?=
 =?utf-8?B?OWMxNTdrOXoza0Y2NTVOZDVmMnVCOGw0ZWIzZ0x5VTVNUUxIeVcvQTlhSG9p?=
 =?utf-8?B?eGV3ckdDVmMrVFJVaHYzdFZwMVQyZ0RZR2hkZ3VtOVlvb2VSUDArRUtFVXl2?=
 =?utf-8?B?ZDVXdW9WN2hyc1dlV2VtNFFRbTVPTkN6S2hhdEd1UHJNN1hFcm0wVnRzY0Fu?=
 =?utf-8?B?ZUJOMkdOWkI3VjlXVU5vS1ZKMCtQNFhMRm9QUXo2NFBhOS82YWlUV0EraXl5?=
 =?utf-8?B?L1hhRHN1SU9LcjdMOGd6b1FIWmdkZjlkK3RSTDUzekhBMHY4WmcvbEJTTVJY?=
 =?utf-8?B?NERMQWVuY29sdFgxZGs0Y2cvWG95SGZIWk01czhKVVg0Qzd2aHJXM2JYVVBJ?=
 =?utf-8?B?YVl6UXgrNVFXcXZUekFGblQzdzNUdDJrRHpBMzhkVkRQUW4zK1lqVzVaS0M0?=
 =?utf-8?B?YWVCdjIvVVNHNVZ1dVV4MFFJMnNkTGZ4NGFrL2svUVFnSWlJQnJjK3g3b29O?=
 =?utf-8?B?cFhaeE5pblZidURDeldtSkIyNzVzYWdsanFzRzRsTFNvVnR2NWp1VVZUcllF?=
 =?utf-8?B?aW0zMWNtaTNlTDA5Tnh4eExLZkpMbFlnaGxEV0tIYUFqL2pPN0JrbllmZHU0?=
 =?utf-8?B?S1M5eUM3RFdvQlhmVG5NR3VNbDBjSDhnNkZSd0lvZ1J5NzlMTWZwYVk5MnJW?=
 =?utf-8?B?OVBVL255SlNkTkJxbGF6M1RyTFN1QXg2dUhucERsOTJpTXl6NG5VVTlnU2dY?=
 =?utf-8?B?MU9HZHRNSmRyc2xXTlRNTk9Zczh1ZTZnSVM0VVVZTnlYYUs5WmVDUG8vWE1s?=
 =?utf-8?B?T0NxbWF4dkxHbFFSN3UvSTl4bnNiSTZNYXpUb1NyVHhwdGZFQ0tIdC9uOGZt?=
 =?utf-8?B?Qms3WncwUkhoelEwaVhEdTRZVS9GU3M1OSs1cW1HZEE3R0lBY25SaTREcFdz?=
 =?utf-8?B?WXdVblAySGdVaDFZZUtnd1NtcnhJYkM0TVBrbC9LVm51azlNZitCNFBhdm5W?=
 =?utf-8?B?dGlQN2Jqbm0zYXgrcWdpZmRTRFVEeEpkK2g1WU0rSElnSGEzeWx6amVjTGtO?=
 =?utf-8?B?Y1VhdG5jOWtrS252aW9xZmtENFpXbDhudXYxUjJRTWZaQm9iY2kxZzEvYUVl?=
 =?utf-8?B?OENkdkF3UWR5R3JoaWNTNDB4bVBoNUJJc3pmdFNIdGhsVHJVb2lKeDhTRDJH?=
 =?utf-8?B?ZkU1V0dRQm9HK2xyUmFFQ0ZsajdDelU5V0NyMWhNMklzT2VRZTRLak1JTHNZ?=
 =?utf-8?B?V3o2TEFMT2gzaGRiVHdlZkF6SnhFa0RiSmg4VWZSbVFKNEtkbmI3bW8zbTVl?=
 =?utf-8?B?eTJDTm5SNVJlbUthYlN4cHQ3SlhrRGZmMHQyREVGODlrOGl1R3RoY2Q3UFVX?=
 =?utf-8?B?OVkxZjlTeW0wQWRObmFJcTlDaDBVbXp4OFJ3UllKQ2IyWVJxRWwrWjBZNk9a?=
 =?utf-8?B?M2QxRFVOcW1GRGxRWDF6ZEZab3pmdE9JZDhYVjZRTjRlRW5xZTlSSlVwNkZW?=
 =?utf-8?B?aUFuWll5MmpJYitkR2Q0ejVjVEdaN2YyQkdFRzB1ZWFSYkM4NEFLbVM3ZXVB?=
 =?utf-8?B?UjYyeWMzdm5kbURQL2xtQ0ZJVitEcXhmL0V2d1RwTmxJR3cwMmZwRGQzcThs?=
 =?utf-8?B?VGV1QXYwVlE0ZEVkcVIvM3IzRnh2aGxKdHFvNFptVzhVN0VrNndCMjJpRUhq?=
 =?utf-8?B?cFNiVDRLSnJQYXRZajZ0Mi80RURrZUs0dEltNHRvNDlVR0crY0ZoVzBMc1Zm?=
 =?utf-8?B?Lzg0TWEwZGxlZ0xVUzBFUDk4dGJOZ3BoaDhvZ0NrNXBxQ2JMSDV6TzdrSEQ4?=
 =?utf-8?B?WkNCUE8vd1NpOHBwVWhpSVRJZERpTlg3Y1ppSXVlWW8wMFZ0THBoMFZ3VnFM?=
 =?utf-8?B?OVBMd282WDJPbmhZZUhMenZJQ2JtRGxFK2JUdGhoUzhXRFJodDlBUT09?=
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd0e404d-184a-40ff-6542-08df5754144e
X-MS-Exchange-CrossTenant-AuthSource: AMCPR10MB992291.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:57:54.0232
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vWe3qaE6tFv4/oaSYd0djnbUtfjr+/FY+6O897qFqlhExCXPhIrAbO2NpL2fOmhn3H7oImlMpDQUL4TkmVt85g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA2PR10MB8785
List-Id: <cip-dev.lists.cip-project.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <cip-dev@lists.cip-project.org>; Fri, 11 Dec 2026 06:58:03 -0000
X-Groupsio-URL: https://lists.cip-project.org/g/cip-dev/message/25350

On 10.12.26 17:13, Quirin Gylstorff wrote:
> 
> 
> On 12/10/26 4:25 PM, Jan Kiszka wrote:
>> On 01.12.26 15:15, Quirin Gylstorff wrote:
>>> Build and use the lavacli image under the tag LAVACLI_TAG (default
>>> "latest"). A branch that changes the image can then publish and test it
>>> under its own tag without replacing the image that the other branches
>>> use.
>>
>> We just solved a similar scenario in OP-TEE by building the image as
>> :testing, then triggering a (sub-)pipeline to use it for the first time,
>> and finally auto-tag it as :latest if that passed.
> 
> Should we add such a automatic update. I would not always prefer it as
> in case i want to test something and don't want to pollute the latest.
> 

A configurable image path (not just a tag) is useful here so that you
can build and push independently of mainline. But for the scheduled
renovation runs, I want them to just work. And here, a staging run can
indeed add value when the image we build becomes more complex.

Jan

-- 
Siemens AG, Foundational Technologies
Linux Expert Center
